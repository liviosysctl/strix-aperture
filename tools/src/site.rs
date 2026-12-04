//! The build: the design system as files, for the repository and for the Claude Design System artifact.

use crate::tokens::{FAMILIES, REQUIRED, Tokens, list, text_of};
use serde_json::{Map, Value, json};
use std::collections::BTreeMap;
use std::fmt::Write as _;
use std::fs;
use std::path::Path;
use std::time::{SystemTime, UNIX_EPOCH};

/// Writes the system. Without `artifact` it goes to design-system/ with everything a consumer on disk
/// needs, and build/preview/ gets a page for each preview. With `artifact` it goes to DIR/project/ in
/// the layout of the artifact: no tokens.css, because the artifact compiles its own, and the index.
pub fn build(root: &Path, tokens: &Tokens, artifact: Option<&Path>) -> Result<(), String> {
    let out = artifact.map_or_else(|| root.join("design-system"), |dir| dir.join("project"));
    if out.exists() {
        fs::remove_dir_all(&out).map_err(|e| format!("{}: {e}", out.display()))?;
    }
    let src = root.join("src");
    let theme = tokens.json.get("theme").ok_or("theme: missing")?;
    let id = text_of(theme, "id")?;
    let title = text_of(&tokens.json, "name")?;

    write(&out.join("tokens.json"), &system_tokens(tokens, theme, artifact.is_some())?)?;
    for doc in ["README.md", "motion.md"] {
        copy(&src.join("docs").join(doc), &out.join(doc))?;
    }
    for name in sorted(&src.join("fonts"))? {
        if name.ends_with(".woff2") || artifact.is_none() {
            copy(&src.join("fonts").join(&name), &out.join("fonts").join(&name))?;
        }
    }

    let components = out.join("components");
    let icons = drawings(&src, "icons")?;
    let pictograms = pictograms(&src)?;
    let wall: Value = serde_json::from_str(&read(&src.join("design/wall.json"))?).map_err(|e| format!("src/design/wall.json: {e}"))?;
    let script = bundle_js(&src, &icons, &pictograms, &wall)?;
    write(&components.join("bundle.css"), &bundle_css(&src, tokens)?)?;
    write(&components.join("bundle.js"), &script)?;
    copy(&src.join("components/index.d.ts"), &components.join("index.d.ts"))?;
    let mut cards = Vec::new();
    for name in sorted(&src.join("components"))? {
        let from = src.join("components").join(&name);
        if !from.is_dir() {
            continue;
        }
        let preview = read(&from.join("preview.html"))?;
        write(&components.join(&name).join("preview.html"), &preview)?;
        // The cover is a preview and nothing else
        if name != "Cover" {
            copy(&from.join("README.md"), &components.join(&name).join("README.md"))?;
        }
        cards.push(name);
    }
    for name in exports(&script)? {
        if !cards.contains(&name) {
            return Err(format!("src/bundle.js names the component {name}, but src/components/{name}/ is missing"));
        }
    }

    if let Some(dir) = artifact {
        write(&out.join("design-system.json"), &index(root, title)?)?;
        println!("built {}: {} cards", dir.display(), cards.len());
        return Ok(());
    }
    write(&out.join("tokens.css"), &css(tokens, id)?)?;
    write(&out.join("themes").join(id).join("theme.toml"), &theme_toml(tokens, theme)?)?;
    copy(&src.join("themes").join(id).join("layout.toml"), &out.join("themes").join(id).join("layout.toml"))?;
    copy(&src.join("design/wall.json"), &out.join("wall.json"))?;
    copy(&src.join("icons/LICENSE"), &out.join("components/LICENSE-Lucide.txt"))?;
    // The QML module for Quickshell: the hand-written components, the tokens and the symbols
    let module = out.join("qml/Aperture");
    for name in sorted(&src.join("qml/Aperture"))? {
        copy(&src.join("qml/Aperture").join(&name), &module.join(&name))?;
    }
    write(&module.join("Ap.qml"), &crate::qml::tokens(tokens, &wall)?)?;
    write(&module.join("Symbols.qml"), &crate::qml::symbols(&icons)?)?;
    write(&module.join("Pictograms.qml"), &crate::qml::pictograms(&pictograms))?;
    copy(&src.join("icons/LICENSE"), &module.join("LICENSE-Lucide.txt"))?;
    for name in ["gallery.qml", "README.md"] {
        copy(&src.join("qml").join(name), &out.join("qml").join(name))?;
    }
    previews(root, &out, id, title, &cards)?;
    println!("built {}: {} cards", out.display(), cards.len());
    Ok(())
}

fn read(path: &Path) -> Result<String, String> {
    fs::read_to_string(path).map_err(|e| format!("{}: {e}", path.display()))
}

fn write(path: &Path, text: &str) -> Result<(), String> {
    if let Some(dir) = path.parent() {
        fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    }
    fs::write(path, text).map_err(|e| format!("{}: {e}", path.display()))
}

fn copy(from: &Path, to: &Path) -> Result<(), String> {
    if let Some(dir) = to.parent() {
        fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    }
    fs::copy(from, to).map(|_| ()).map_err(|e| format!("{} to {}: {e}", from.display(), to.display()))
}

/// The names in a folder, sorted, so two builds of the same sources are the same bytes.
fn sorted(dir: &Path) -> Result<Vec<String>, String> {
    let mut names = Vec::new();
    for entry in fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))? {
        names.push(entry.map_err(|e| e.to_string())?.file_name().to_string_lossy().into_owned());
    }
    names.sort();
    Ok(names)
}

// ------------------------------------------------------------------ tokens

/// tokens.json in the shape of a design system artifact: every family a list of name, value and usage,
/// colours by theme. The artifact knows no width of a typeface, so there it moves into the usage note.
fn system_tokens(tokens: &Tokens, theme: &Value, artifact: bool) -> Result<String, String> {
    let id = text_of(theme, "id")?;
    let mut colours = Vec::new();
    for entry in list(&tokens.json, "color")? {
        colours.push(json!({ "name": text_of(entry, "name")?, "value": { id: text_of(entry, "value")? }, "usage": text_of(entry, "usage")? }));
    }
    for (name, value) in tokens.terminal()? {
        colours.push(json!({ "name": format!("term-{name}"), "value": { id: value }, "usage": format!("Terminal: {name}.") }));
    }
    let kind = tokens.json.get("type").ok_or("type: missing")?;
    let mut fonts = Vec::new();
    for font in list(kind, "fonts")? {
        let mut font = font.clone();
        if let (true, Some(map)) = (artifact, font.as_object_mut()) {
            map.remove("stretch");
        }
        fonts.push(font);
    }
    let mut groups: Vec<Value> = Vec::new();
    for (family, title) in [("sans", "Voice and interface"), ("mono", "Typed")] {
        let mut styles = Vec::new();
        for style in list(kind, "styles")? {
            if text_of(style, "family")? != family {
                continue;
            }
            let mut style = style.clone();
            if let Some(map) = style.as_object_mut() {
                map.remove("family");
                if artifact {
                    let width = map.remove("fontStretch").and_then(|w| w.as_str().map(|w| w.trim_end_matches('%').to_string()));
                    let usage = map.get("usage").and_then(Value::as_str).unwrap_or_default().to_string();
                    if let Some(width) = width.filter(|w| w != "100") {
                        map.insert("usage".to_string(), json!(format!("{usage} Set at width {width}.")));
                    }
                }
            }
            styles.push(style);
        }
        groups.push(json!({ "name": title, "family": family, "styles": styles }));
    }
    let mut all = json!({
        "name": text_of(&tokens.json, "name")?,
        "version": tokens.json.get("version").cloned().unwrap_or(json!(1)),
        "color": { "themes": [{ "id": id, "name": text_of(theme, "name")? }], "tokens": colours },
        "type": { "fonts": fonts, "families": kind.get("families").cloned().unwrap_or(json!({})), "groups": groups },
    });
    for family in FAMILIES {
        all[family] = json!({ "tokens": list(&tokens.json, family)? });
    }
    pretty(&all)
}

fn pretty(value: &Value) -> Result<String, String> {
    serde_json::to_string_pretty(value).map(|s| s + "\n").map_err(|e| e.to_string())
}

/// tokens.css: every token as a custom property under the theme's id, so a part of a page that
/// carries `data-theme` shows Aperture while the rest keeps the system around it.
fn css(tokens: &Tokens, id: &str) -> Result<String, String> {
    let mut s = format!("/* {} — generated from tokens.json */\n", text_of(&tokens.json, "name")?);
    let kind = tokens.json.get("type").ok_or("type: missing")?;
    for font in list(kind, "fonts")? {
        let _ = write!(
            s,
            "@font-face {{ font-family: \"{}\"; src: url(\"{}\") format(\"woff2\"); font-weight: {}; font-style: {}; ",
            text_of(font, "family")?,
            text_of(font, "file")?,
            text_of(font, "weight")?,
            text_of(font, "style")?
        );
        if let Some(stretch) = font.get("stretch").and_then(Value::as_str) {
            let _ = write!(s, "font-stretch: {stretch}; ");
        }
        s.push_str("font-display: block; }\n");
    }
    let _ = writeln!(s, "[data-theme=\"{id}\"] {{");
    for entry in list(&tokens.json, "color")? {
        let _ = writeln!(s, "  --{}: {};", text_of(entry, "name")?, text_of(entry, "value")?);
    }
    for (name, value) in tokens.terminal()? {
        let _ = writeln!(s, "  --term-{name}: {value};");
    }
    for family in FAMILIES {
        for entry in list(&tokens.json, family)? {
            let _ = writeln!(s, "  --{}: {};", text_of(entry, "name")?, text_of(entry, "value")?);
        }
    }
    let families = kind.get("families").and_then(Value::as_object).ok_or("type.families: missing")?;
    for (name, value) in families {
        let _ = writeln!(s, "  --font-{name}: {};", value.as_str().unwrap_or_default());
    }
    s.push_str("}\n");
    Ok(s)
}

/// theme.toml in format 1 of the theme engine of StrixOS: the ten required colours, then every
/// other colour under its own name, then the terminal.
fn theme_toml(tokens: &Tokens, theme: &Value) -> Result<String, String> {
    let variant = text_of(theme, "variant")?;
    let name = text_of(theme, "name")?;
    let description = text_of(theme, "description")?;
    let mut s = String::new();
    let _ = writeln!(s, "# {name}. {description}");
    s.push_str("# Generated by apertureui build from src/design/tokens.json. Edit that file and build again.\n");
    s.push_str("# The ten required colours carry the same names in StrixUI; every other token is an extra colour.\n");
    let _ = writeln!(s, "format = 1\nname = \"{name}\"\ndescription = \"{description}\"\ndefault-variant = \"{variant}\"\n");
    let _ = writeln!(s, "[variants.{variant}]\nname = \"{}{}\"\nappearance = \"{variant}\"\n", variant[..1].to_uppercase(), &variant[1..]);
    let _ = writeln!(s, "[variants.{variant}.colors]");
    let mut values = BTreeMap::new();
    let mut order = Vec::new();
    for entry in list(&tokens.json, "color")? {
        values.insert(text_of(entry, "name")?, text_of(entry, "value")?);
        order.push(text_of(entry, "name")?);
    }
    for name in REQUIRED {
        let _ = writeln!(s, "{name} = \"{}\"", values.get(name).ok_or(format!("{name}: the theme engine requires it"))?);
    }
    s.push_str("# every other token of the design system, under its own name\n");
    for name in order.iter().filter(|n| !REQUIRED.contains(n)) {
        let _ = writeln!(s, "{name} = \"{}\"", values[name]);
    }
    let _ = writeln!(s, "\n[variants.{variant}.terminal]");
    for (name, value) in tokens.terminal()? {
        let _ = writeln!(s, "{name} = \"{value}\"");
    }
    Ok(s)
}

// ------------------------------------------------------------------ bundle

/// The line in src/bundle.css that the type classes replace.
const TYPE_MARK: &str = "/* @type: the build writes one class for each type style of tokens.json here */";

/// bundle.css with one class for each type style. The width of the typeface is set by its axis, so
/// the class holds wherever the font is loaded from.
fn bundle_css(src: &Path, tokens: &Tokens) -> Result<String, String> {
    let sheet = read(&src.join("bundle.css"))?;
    if !sheet.contains(TYPE_MARK) {
        return Err("src/bundle.css: the line that marks the place of the type classes is missing".to_string());
    }
    let kind = tokens.json.get("type").ok_or("type: missing")?;
    let mut classes = String::new();
    for style in list(kind, "styles")? {
        let family = text_of(style, "family")?;
        let _ = write!(
            classes,
            ".ap-{} {{ font-family: var(--font-{family}); font-size: {}; line-height: {}; font-weight: {};",
            text_of(style, "name")?,
            text_of(style, "fontSize")?,
            text_of(style, "lineHeight")?,
            style.get("fontWeight").and_then(Value::as_u64).ok_or("fontWeight: missing")?
        );
        if family == "sans" {
            let _ = write!(classes, " font-variation-settings: \"wdth\" {};", text_of(style, "fontStretch")?.trim_end_matches('%'));
        }
        classes.push_str(" }\n");
    }
    Ok(sheet.replace(TYPE_MARK, classes.trim_end()))
}

/// The drawings of a folder of src/ (icons, pictograms): what each one draws, by its name.
fn drawings(src: &Path, folder: &str) -> Result<BTreeMap<String, String>, String> {
    let mut drawings = BTreeMap::new();
    for name in sorted(&src.join(folder))? {
        if let Some(stem) = name.strip_suffix(".svg") {
            drawings.insert(stem.to_string(), drawing(&read(&src.join(folder).join(&name))?).ok_or(format!("src/{folder}/{name}: no svg"))?);
        }
    }
    Ok(drawings)
}

/// The pictograms of src/pictograms/, each as the one filled path it is drawn with.
fn pictograms(src: &Path) -> Result<BTreeMap<String, String>, String> {
    let mut paths = BTreeMap::new();
    for (name, drawing) in drawings(src, "pictograms")? {
        let path = crate::qml::path(&drawing).map_err(|e| format!("src/pictograms/{name}.svg: {e}"))?;
        paths.insert(name, path);
    }
    Ok(paths)
}

/// bundle.js with the symbols, the pictograms and the wall written in.
fn bundle_js(src: &Path, icons: &BTreeMap<String, String>, pictograms: &BTreeMap<String, String>, wall: &Value) -> Result<String, String> {
    let json = |map: &BTreeMap<String, String>| serde_json::to_string(map).map_err(|e| e.to_string());
    let script = read(&src.join("bundle.js"))?.replace("__ICONS__", &json(icons)?).replace("__PICTOGRAMS__", &json(pictograms)?).replace("__WALL__", &wall.to_string());
    // A page may put the script inline, where either of these would end or escape its element
    for bad in ["</script", "<!--"] {
        if script.to_lowercase().contains(bad) {
            return Err(format!("src/bundle.js: must not contain {bad}"));
        }
    }
    Ok(script)
}

/// What is drawn in a symbol's file: everything between its svg tags, on one line.
fn drawing(svg: &str) -> Option<String> {
    let open = svg.find("<svg")?;
    let start = open + svg[open..].find('>')? + 1;
    let end = svg.rfind("</svg>")?;
    Some(svg[start..end].split_whitespace().collect::<Vec<_>>().join(" ").replace(" />", "/>"))
}

/// The components the first line of bundle.js names.
fn exports(script: &str) -> Result<Vec<String>, String> {
    let line = script.lines().next().unwrap_or_default();
    let header = line.strip_prefix("/* @ds-bundle: ").and_then(|l| l.strip_suffix(" */")).ok_or("src/bundle.js: line 1 is not the bundle header")?;
    let header: Value = serde_json::from_str(header).map_err(|e| format!("src/bundle.js, line 1: {e}"))?;
    let mut names = Vec::new();
    for component in list(&header, "components")? {
        names.push(text_of(component, "name")?.to_string());
    }
    Ok(names)
}

// ------------------------------------------------------------------ previews, index

/// A local copy of what the artifact shows: one page for each preview with the tokens, the stylesheet
/// and the script loaded, as the artifact's frame does.
fn previews(root: &Path, out: &Path, id: &str, title: &str, cards: &[String]) -> Result<(), String> {
    let dir = root.join("build/preview");
    if dir.exists() {
        fs::remove_dir_all(&dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    }
    let system = "../../design-system";
    let head = format!(
        "<head><link rel=\"stylesheet\" href=\"{system}/tokens.css\"><link rel=\"stylesheet\" href=\"{system}/components/bundle.css\"><script src=\"{system}/components/bundle.js\"></script>"
    );
    let mut links = String::new();
    for name in cards {
        let page = read(&out.join("components").join(name).join("preview.html"))?;
        if !page.contains("<html lang=\"en\">") || !page.contains("<head>") {
            return Err(format!("src/components/{name}/preview.html: needs <html lang=\"en\"> and <head>"));
        }
        let page = page.replacen("<html lang=\"en\">", &format!("<html lang=\"en\" data-theme=\"{id}\">"), 1).replacen("<head>", &head, 1);
        write(&dir.join(format!("{name}.html")), &page)?;
        let _ = write!(links, "<li><a href=\"{name}.html\">{name}</a></li>");
    }
    write(
        &dir.join("index.html"),
        &format!(
            "<!doctype html><html lang=\"en\"><head><meta charset=\"utf-8\"><title>{title} previews</title></head><body><h1>{title} previews</h1><ul>{links}</ul></body></html>\n"
        ),
    )
}

/// The index of the artifact. tools/artifact.json says which artifact this repository publishes to.
fn index(root: &Path, title: &str) -> Result<String, String> {
    let path = root.join("tools/artifact.json");
    let artifact: Value = serde_json::from_str(&read(&path)?).map_err(|e| format!("{}: {e}", path.display()))?;
    let now = SystemTime::now().duration_since(UNIX_EPOCH).map_err(|e| e.to_string())?.as_secs();
    pretty(&json!({
        "v": 3,
        "layout": "files",
        "createdOnFiles": { "v": 1, "at": text_of(&artifact, "created")? },
        "title": title,
        "namespace": "Aperture",
        "libraries": [],
        "sections": {},
        "groups": [],
        "assetGroups": Map::new(),
        "blobs": {},
        "docs": { "sections": [] },
        "lastChange": { "by": "Livio", "at": iso(now), "via": "strix-aperture repository", "note": "Built from the strix-aperture repository." },
    }))
}

/// Seconds since 1970 as a time in UTC, the way the artifact writes one: 2026-11-30T15:04:05Z.
fn iso(seconds: u64) -> String {
    let (days, rest) = (seconds / 86_400, seconds % 86_400);
    // Days to a date of the Gregorian calendar, counted in eras of 400 years from 1 March of year 0
    let shifted = days + 719_468;
    let (era, day_of_era) = (shifted / 146_097, shifted % 146_097);
    let year_of_era = (day_of_era - day_of_era / 1_460 + day_of_era / 36_524 - day_of_era / 146_096) / 365;
    let day_of_year = day_of_era - (365 * year_of_era + year_of_era / 4 - year_of_era / 100);
    let shifted_month = (5 * day_of_year + 2) / 153;
    let day = day_of_year - (153 * shifted_month + 2) / 5 + 1;
    let month = if shifted_month < 10 { shifted_month + 3 } else { shifted_month - 9 };
    let year = year_of_era + era * 400 + u64::from(month <= 2);
    format!("{year:04}-{month:02}-{day:02}T{:02}:{:02}:{:02}Z", rest / 3_600, rest % 3_600 / 60, rest % 60)
}

#[cfg(test)]
mod tests {
    use super::{drawing, exports, iso};

    #[test]
    fn a_time_reads_as_utc() {
        assert_eq!(iso(0), "1970-01-01T00:00:00Z");
        assert_eq!(iso(951_782_400), "2000-02-29T00:00:00Z");
        assert_eq!(iso(1_796_050_800), "2026-11-30T15:00:00Z");
    }

    #[test]
    fn a_symbol_is_what_is_between_its_tags() {
        let svg = "<!-- note -->\n<svg\n  viewBox=\"0 0 24 24\"\n>\n  <path d=\"M1 1\" />\n  <circle r=\"2\" />\n</svg>\n";
        assert_eq!(drawing(svg).as_deref(), Some("<path d=\"M1 1\"/> <circle r=\"2\"/>"));
        assert_eq!(drawing("no drawing"), None);
    }

    #[test]
    fn the_header_names_the_components() {
        let script = "/* @ds-bundle: {\"format\": 4, \"namespace\": \"Aperture\", \"components\": [{\"name\": \"Wall\"}, {\"name\": \"Plate\"}]} */\nvar a;";
        assert_eq!(exports(script), Ok(vec!["Wall".to_string(), "Plate".to_string()]));
        assert!(exports("var a;").is_err());
    }
}
