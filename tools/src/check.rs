//! The contrast check: every pair of colours that meets in the system has to hold.

use crate::colour::Colour;
use crate::tokens::{ANSI, Tokens};

/// One pair that has to hold: `fore` on `ground` at `least`:1.
struct Pair {
    fore: &'static str,
    ground: &'static str,
    least: f64,
}

const fn pair(fore: &'static str, ground: &'static str, least: f64) -> Pair {
    Pair { fore, ground, least }
}

/// The rules of the theme engine first, then those of the design system.
const PAIRS: &[Pair] = &[
    pair("text", "background", 4.5),
    pair("text", "surface", 4.5),
    pair("text-muted", "surface", 4.5),
    pair("on-accent", "accent", 4.5),
    pair("error", "surface", 4.5),
    pair("focus", "background", 3.0),
    pair("focus", "surface", 3.0),
    pair("term-foreground", "term-background", 4.5),
    pair("text-muted", "background", 4.5),
    pair("text-faint", "surface", 4.5),
    pair("text", "surface-raised", 4.5),
    pair("text", "accent-soft", 4.5),
    pair("text", "go-soft", 4.5),
    pair("accent-text", "surface", 4.5),
    pair("accent-text", "accent-soft", 4.5),
    pair("on-accent", "accent-hover", 3.0),
    pair("on-accent", "accent-pressed", 4.5),
    pair("accent", "surface", 3.0),
    pair("go-text", "surface", 4.5),
    pair("go-text", "go-soft", 4.5),
    pair("on-go", "go", 4.5),
    pair("on-go", "go-hover", 4.5),
    pair("on-go", "go-pressed", 4.5),
    pair("go-pressed", "surface", 3.0),
    pair("go", "smoke-top", 3.0),
    pair("warning", "surface", 4.5),
    pair("success", "surface", 4.5),
    pair("info", "surface", 4.5),
    pair("border-strong", "surface", 3.0),
    pair("line", "surface-sunken", 4.5),
    pair("on-smoke", "smoke", 4.5),
    pair("on-smoke", "smoke-top", 4.5),
    pair("on-smoke-muted", "smoke-top", 4.5),
    pair("syntax-keyword", "surface", 4.5),
    pair("syntax-string", "surface", 4.5),
    pair("syntax-number", "surface", 4.5),
    pair("syntax-function", "surface", 4.5),
    pair("syntax-type", "surface", 4.5),
    pair("syntax-constant", "surface", 4.5),
    pair("syntax-comment", "surface", 4.5),
    pair("syntax-operator", "surface", 4.5),
    pair("chart-1", "surface", 3.0),
    pair("chart-2", "surface", 3.0),
    pair("chart-3", "surface", 3.0),
    pair("chart-4", "surface", 3.0),
    pair("chart-5", "surface", 3.0),
    pair("core-glados", "core-glass", 3.0),
    pair("core-alerts", "core-glass", 3.0),
    pair("core-news", "core-glass", 3.0),
    pair("core-backup", "core-glass", 3.0),
    pair("core-deploy", "core-glass", 3.0),
    pair("core-monitor", "core-glass", 3.0),
    pair("core-watchdog", "core-glass", 3.0),
    pair("core-fault", "core-glass", 3.0),
    pair("core-line", "smoke-top", 3.0),
];

pub fn check(tokens: &Tokens) -> Result<bool, String> {
    let mut fails = 0;
    let mut report = |what: &str, ratio: f64, least: f64| {
        let ok = ratio + 1e-9 >= least;
        if !ok {
            fails += 1;
        }
        println!("{} {what:<44} {ratio:>5.2}  (at least {least})", if ok { "ok  " } else { "FAIL" });
    };
    for p in PAIRS {
        let ground = tokens.colour(p.ground)?;
        let ratio = tokens.colour(p.fore)?.over(ground).contrast(ground);
        report(&format!("{} on {}", p.fore, p.ground), ratio, p.least);
    }
    for name in ANSI {
        // Black and white of a palette are grounds as much as inks; every other colour is read as text
        if matches!(name, "white" | "bright-white") {
            continue;
        }
        let ground = tokens.colour("term-background")?;
        let ratio = tokens.colour(&format!("term-{name}"))?.contrast(ground);
        report(&format!("term-{name} on term-background"), ratio, 4.5);
    }
    // A clear plate is drawn over the wall at the plate opacity: the darkest thing behind it is a seam,
    // the lightest the edge of a panel. Text has to hold on both.
    let plate = tokens.number("opacity", "plate-glass")?;
    let white = Colour::parse("#ffffff").ok_or("white")?;
    for behind in ["wall-seam", "wall-panel-shade", "wall-edge"] {
        let ground = white.with_alpha(plate).over(tokens.colour(behind)?);
        for fore in ["text", "text-muted", "text-faint", "accent-text", "go-text", "error", "success", "warning"] {
            report(&format!("{fore} on a plate over {behind}"), tokens.colour(fore)?.contrast(ground), 4.5);
        }
        report(&format!("border-strong on a plate over {behind}"), tokens.colour("border-strong")?.contrast(ground), 3.0);
    }
    // Smoked glass over the wall
    let smoke = tokens.number("opacity", "smoke-glass")?;
    for (glass, behind) in [("smoke", "wall-edge"), ("smoke-top", "wall-edge")] {
        let ground = tokens.colour(glass)?.with_alpha(smoke).over(tokens.colour(behind)?);
        for fore in ["on-smoke", "on-smoke-muted"] {
            report(&format!("{fore} on {glass} over {behind}"), tokens.colour(fore)?.contrast(ground), 4.5);
        }
        report(&format!("go on {glass} over {behind}"), tokens.colour("go")?.contrast(ground), 3.0);
    }
    // The appearance has to match the colours
    let light = tokens.colour("text")?.luminance() < tokens.colour("background")?.luminance();
    println!("{} the variant is light and its text is darker than its background", if light { "ok  " } else { "FAIL" });
    if !light {
        fails += 1;
    }
    println!("FAILS {fails}");
    Ok(fails == 0)
}
