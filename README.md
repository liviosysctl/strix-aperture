# ApertureUI

The design system of Aperture, the part of the homelab that talks and thinks: GLaDOS and her staff, the assistant, the channels. On Strix it is the look of Desktop 0, the desktop of the assistant, and of the layer the staff slips over the Strix app. It stands beside [StrixUI](https://github.com/liviosysctl/StrixUI) and shares its measures, its motion curves and its mono, so the two meet without a jump.

A wall of pale panels, clear plates in front of it on a grid, a bar of single pieces at the left, smoked glass for what a core has to ask, and lights that flicker on. Light only, and round throughout. Nothing in it is taken from a game.

## Status

Version 1 holds the foundations and every component twice: as plain HTML with a preview, and as the QML module `Aperture` for Quickshell, with which StrixOS draws Desktop 0. Next come the widget templates the assistant builds from and the forms of the Tafel.

## What is here

| Path | What |
|---|---|
| `design-system/` | The built system. Generated; never edit it by hand. |
| `design-system/README.md` | The brand book: principles, content, colour, type, the wall, plates and the grid, smoked glass, shape, the bar, the mark of a state, cores, symbols, using the system in code |
| `design-system/motion.md` | Motion tokens, rules, coming to Desktop 0 step by step, and the catalogue of every moving element |
| `design-system/tokens.json`, `tokens.css` | Every token: colours with the terminal colours, type, spacing, radius, shadow, line, size, duration, easing, opacity |
| `design-system/components/` | `bundle.css` and `bundle.js` (`window.Aperture`), `index.d.ts`, and a folder for each component with its guidelines (`README.md`) and a live preview (`preview.html`): Wall, Desk, Plate, Window, SmokedGlass, Bar, Greeting, Core, Row, Mark, Meter, Lamps, Button, Field, and the screen DesktopZero |
| `design-system/qml/` | The QML module `Aperture` for Quickshell (`import Aperture`): the tokens as the singleton `Ap`, the symbols, and every component; `gallery.qml` shows them on one sheet |
| `design-system/themes/aperture/` | `theme.toml` in format 1 of the theme engine of StrixOS and `layout.toml` |
| `design-system/wall.json` | The wall: one field of panels on the grid, repeated across the screen |
| `design-system/fonts/` | Archivo and IBM Plex Mono (both SIL Open Font License) |
| `src/` | Sources: `design/tokens.json` and `design/wall.json`, the texts in `docs/`, `bundle.css` and `bundle.js`, `components/`, the QML module in `qml/`, the symbols in `icons/` (Lucide, ISC licence), `themes/aperture/layout.toml`, the fonts |
| `tools/` | `apertureui`, the tools of the design system in Rust: build and contrast check |

## Build

```sh
cargo apertureui check                  # contrast of every colour pair, ends with FAILS 0
cargo apertureui build                  # checks, then writes design-system/ and build/preview/
cargo apertureui build --artifact DIR   # the same system as the Claude Design System artifact expects it
cargo apertureui render-qml             # draws the gallery of the QML module with Qt's qml tool; fails on any QML error
(cd tools && cargo test && cargo clippy --all-targets -- -D warnings)
```

`cargo apertureui` is an alias in `.cargo/config.toml` for the `apertureui` binary in `tools/`. The build needs only Rust; `render-qml` also needs Qt's `qml` tool (on the PATH, or named by `QML`) and the two typefaces installed. `build/preview/index.html` lists a page for each preview, with the tokens, the stylesheet and the script loaded.

The design system is also published as a Claude Design System artifact; `tools/artifact.json` names it. `build --artifact DIR` writes its files under `DIR/project/`.

## Use it

- StrixOS takes this repository as a flake input: `design-system/themes/aperture/` is the theme of Desktop 0, `design-system/qml/Aperture` the module its shell draws the desktop with, and Archivo comes along as a typeface of the system.
- Quickshell: put `design-system/qml` on the import path and `import Aperture` (`design-system/qml/README.md`).
- HTML: load `design-system/tokens.css`, then `components/bundle.css` and `components/bundle.js`, put `data-theme="aperture"` and the class `ap` on the element that shows Aperture, and call `Aperture.hydrate(root)`. A page of Strix around it keeps its own tokens.
