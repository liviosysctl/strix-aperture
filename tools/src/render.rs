//! apertureui render-qml: the gallery of the QML module as pictures, drawn with Qt's qml tool.
//! Any error of QML fails it, so a module that does not load never leaves the repository.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

/// The page the qml tool loads: it shows the gallery, waits until the arrival is over and saves
/// two pictures, the desk at rest and the desk with a plate open.
const RUNNER: &str = r#"import QtQuick

Window {
    id: window
    visible: true
    width: gallery.item ? gallery.item.width : 1280
    height: gallery.item ? gallery.item.height : 960
    Loader { id: gallery; source: @GALLERY@; onStatusChanged: if (status === Loader.Error) Qt.exit(1) }
    Timer {
        interval: 600
        running: true
        onTriggered: gallery.item.grabToImage(first => {
            first.saveToFile(@REST@)
            gallery.item.opened = true
            second.start()
        })
    }
    Timer {
        id: second
        interval: 1200
        onTriggered: gallery.item.grabToImage(open => {
            open.saveToFile(@OPEN@)
            Qt.quit()
        })
    }
}
"#;

fn quoted(path: &Path, scheme: &str) -> String {
    format!("\"{scheme}{}\"", path.display())
}

/// The qml tool: $QML, or `qml` on the PATH.
fn tool() -> Result<PathBuf, String> {
    if let Some(path) = std::env::var_os("QML") {
        return Ok(PathBuf::from(path));
    }
    let path = std::env::var_os("PATH").unwrap_or_default();
    std::env::split_paths(&path).map(|dir| dir.join("qml")).find(|p| p.is_file()).ok_or("no qml tool found: put Qt's qml on the PATH or set QML".to_string())
}

pub fn qml(root: &Path) -> Result<bool, String> {
    let module = root.join("design-system/qml");
    let renders = root.join("build/renders");
    fs::create_dir_all(&renders).map_err(|e| format!("{}: {e}", renders.display()))?;
    let (rest, open) = (renders.join("qml-desk.png"), renders.join("qml-open.png"));
    for old in [&rest, &open] {
        let _ = fs::remove_file(old);
    }
    let runner = root.join("build/render-qml.qml");
    let page = RUNNER
        .replace("@GALLERY@", &quoted(&module.join("gallery.qml"), "file://"))
        .replace("@REST@", &quoted(&rest, ""))
        .replace("@OPEN@", &quoted(&open, ""));
    fs::write(&runner, page).map_err(|e| format!("{}: {e}", runner.display()))?;

    let mut command = Command::new(tool()?);
    // Qt may write to the journal instead of stderr: its errors are what this command is for
    command.arg("-I").arg(&module).arg(&runner).env("QT_FORCE_STDERR_LOGGING", "1");
    // Without a display Qt draws in software: shadows are missing in the pictures
    if std::env::var_os("DISPLAY").is_none() && std::env::var_os("WAYLAND_DISPLAY").is_none() {
        command.env("QT_QPA_PLATFORM", "offscreen");
    }
    let run = command.output().map_err(|e| format!("the qml tool does not run: {e}"))?;
    let said = String::from_utf8_lossy(&run.stderr);
    let errors: Vec<&str> =
        said.lines().filter(|l| l.contains("file://") || l.contains("Error") || l.contains("is not a type") || l.contains("Did not load")).collect();
    for error in &errors {
        println!("  {error}");
    }
    let mut holds = errors.is_empty();
    for picture in [&rest, &open] {
        let drawn = picture.is_file();
        holds &= drawn;
        println!("{} {}", if drawn && errors.is_empty() { "ok  " } else { "FAIL" }, picture.strip_prefix(root).unwrap_or(picture).display());
    }
    Ok(holds)
}
