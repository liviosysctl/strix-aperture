//! src/design/tokens.json: the one source of every token.

use crate::colour::Colour;
use serde_json::Value;
use std::collections::BTreeMap;
use std::fs;
use std::path::Path;

/// The ten colours the theme engine of StrixOS asks of every theme, in its order.
pub const REQUIRED: [&str; 10] = ["background", "surface", "border", "text", "text-muted", "accent", "on-accent", "focus", "error", "warning"];

/// The sixteen colours of a terminal, in the order of the palette.
pub const ANSI: [&str; 16] = [
    "black",
    "red",
    "green",
    "yellow",
    "blue",
    "magenta",
    "cyan",
    "white",
    "bright-black",
    "bright-red",
    "bright-green",
    "bright-yellow",
    "bright-blue",
    "bright-magenta",
    "bright-cyan",
    "bright-white",
];

/// Every family of tokens besides colour and type, in the order they are written out.
pub const FAMILIES: [&str; 9] = ["spacing", "radius", "shadow", "line", "size", "duration", "easing", "opacity", "motion"];

/// src/design/tokens.json, read once.
pub struct Tokens {
    pub json: Value,
    colours: BTreeMap<String, Colour>,
}

impl Tokens {
    /// The terminal colours in the order of a theme: the four of the window, then the palette.
    pub fn terminal(&self) -> Result<Vec<(&'static str, &str)>, String> {
        let terminal = self.json.get("terminal").and_then(Value::as_object).ok_or("terminal: missing")?;
        let mut all = Vec::new();
        for name in ["background", "foreground", "cursor", "selection"].into_iter().chain(ANSI) {
            let value = terminal.get(name).and_then(Value::as_str).ok_or(format!("terminal.{name}: missing"))?;
            all.push((name, value));
        }
        Ok(all)
    }

    pub fn read(root: &Path) -> Result<Self, String> {
        let path = root.join("src/design/tokens.json");
        let text = fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display()))?;
        let json: Value = serde_json::from_str(&text).map_err(|e| format!("{}: {e}", path.display()))?;
        let mut colours = BTreeMap::new();
        for entry in list(&json, "color")? {
            let name = text_of(entry, "name")?;
            let value = text_of(entry, "value")?;
            let colour = Colour::parse(value).ok_or(format!("{name}: {value} is no colour (#rrggbb or #rrggbbaa)"))?;
            if colours.insert(name.to_string(), colour).is_some() {
                return Err(format!("{name}: named twice"));
            }
        }
        let terminal = json.get("terminal").and_then(Value::as_object).ok_or("terminal: missing")?;
        for (name, value) in terminal {
            let value = value.as_str().ok_or(format!("terminal.{name}: no text"))?;
            let colour = Colour::parse(value).ok_or(format!("terminal.{name}: {value} is no colour"))?;
            colours.insert(format!("term-{name}"), colour);
        }
        // A name stands for one thing: a colour and a size of the same name would overwrite each other
        let mut names: Vec<&str> = colours.keys().map(String::as_str).collect();
        for family in FAMILIES {
            for entry in list(&json, family)? {
                names.push(text_of(entry, "name")?);
            }
        }
        names.sort_unstable();
        if let Some(twice) = names.windows(2).find(|w| w[0] == w[1]) {
            return Err(format!("{}: named twice across the token families", twice[0]));
        }
        Ok(Self { json, colours })
    }

    pub fn colour(&self, name: &str) -> Result<Colour, String> {
        self.colours.get(name).copied().ok_or(format!("{name}: no such colour"))
    }

    pub fn number(&self, family: &str, name: &str) -> Result<f64, String> {
        for entry in list(&self.json, family)? {
            if text_of(entry, "name")? == name {
                let value = text_of(entry, "value")?;
                return value.parse().map_err(|_| format!("{name}: {value} is no number"));
            }
        }
        Err(format!("{family}: no {name}"))
    }
}

pub fn list<'a>(json: &'a Value, key: &str) -> Result<&'a Vec<Value>, String> {
    json.get(key).and_then(Value::as_array).ok_or(format!("{key}: missing or no list"))
}

pub fn text_of<'a>(entry: &'a Value, key: &str) -> Result<&'a str, String> {
    entry.get(key).and_then(Value::as_str).ok_or(format!("{key}: missing in {entry}"))
}
