//! The tools of ApertureUI.
//!
//!   cargo apertureui check                  contrast of every colour pair, ends with FAILS 0
//!   cargo apertureui build                  checks, then writes design-system/ and build/preview/ from src/
//!   cargo apertureui build --artifact DIR   the same system as the Claude Design System artifact expects it
//!   cargo apertureui render-qml             draws the gallery of the QML module to build/renders/; fails on any QML error
//!
//! Everything under design-system/ is written here and never edited by hand.

mod check;
mod colour;
mod qml;
mod render;
mod site;
mod tokens;

use std::path::{Path, PathBuf};
use std::process::ExitCode;
use tokens::Tokens;

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let root = root();
    let build = |artifact: Option<&Path>| {
        let tokens = Tokens::read(&root)?;
        let holds = check::check(&tokens)?;
        if holds {
            site::build(&root, &tokens, artifact)?;
        }
        Ok(holds)
    };
    let result = match args.iter().map(String::as_str).collect::<Vec<_>>().as_slice() {
        ["check"] => Tokens::read(&root).and_then(|t| check::check(&t)),
        ["build"] => build(None),
        ["build", "--artifact", dir] => build(Some(Path::new(dir))),
        ["render-qml"] => render::qml(&root),
        _ => Err("Use: cargo apertureui check | build [--artifact DIR] | render-qml".to_string()),
    };
    match result {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => ExitCode::FAILURE,
        Err(message) => {
            eprintln!("{message}");
            ExitCode::FAILURE
        }
    }
}

/// The repository: the folder above tools/.
fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).parent().map(Path::to_path_buf).unwrap_or_default()
}
