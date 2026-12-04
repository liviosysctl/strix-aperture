# The QML module

`Aperture` is the design system for Quickshell: the shell of Strix draws Desktop 0 with it, and the assistant builds its plates from it. It needs QtQuick, QtQuick.Shapes and QtQuick.Effects and nothing else.

Put this folder on the import path (`QML_IMPORT_PATH`, or `qml -I <this folder>`) and `import Aperture`. The fonts Archivo and IBM Plex Mono have to be installed.

| Type | What |
|---|---|
| `Ap` | The tokens as a singleton, in camelCase: `Ap.go`, `Ap.cell`, `Ap.durSlow`, `Ap.easeOut`. A token that begins with `on-` is written `inkOn…` (`Ap.inkOnSmoke`), because QML reads a name that begins with `on` as the handler of a signal. `Ap.reducedMotion` is set by the host. |
| `Symbols`, `Symbol` | The Lucide symbols in use, each as a path, and one of them drawn |
| `Pictograms`, `Pictogram`, `PictogramRow` | The pictograms of the system, own drawings, each as a filled path; one on its tile, lit, near or off; the row of them at the foot of a sign |
| `Type` | Text in one of the type styles: `Type { style: "heading" }` |
| `Desk`, `Wall` | Desktop 0 as a whole with its arrival, and the wall alone. The wall puts one panel under everything mounted on it, so no seam runs behind a plate |
| `Plate` | A clear plate on its cells; with `more` it opens to a window, of every cell or of `windowW` by `windowH` cells with the room dimmed behind it |
| `Sign` | The sign of the facility: a large numeral, the state, a name, rows of measures and the row of pictograms. A wall of signs stands in a window |
| `Entry`, `Rule`, `Pair`, `Numeral` | What stands on a plate: a row, the one hair line, a label with its value, the number of a plate of one cell |
| `Tick`, `Mark`, `Meter`, `Lamps` | The tick box, the mark of a state, a share as a line, steps as lamps |
| `SmokedGlass`, `Pill`, `Field`, `Expand` | What a core slips in, a button, a line to type into, the button that opens a plate |
| `Greeting`, `Core`, `Wave` | What a core says first, a core, its voice as a wave |
| `Piece`, `PieceKey` | A piece of the bar and one part of it |
| `Shadow` | The shadow under a plate, a bar piece or smoked glass; it falls further as the plate lifts |
| `Chord` | The key card: the key that was just pressed, for a moment on the desk (`chord.show("Super Alt 3", "Open a plate")`) |
| `Lift`, `Dots`, `Flip` | The parts every motion is made of (`motion.md`): following the pointer on the one spring, resolving from dots, turning over like a flap. With `Desk.wave` (a wave from where you acted) and `Desk.delay` (when it reaches an item) they make direct manipulation |

Every file begins with what it is for and an example. `gallery.qml` beside this file shows all of them on one sheet; `cargo apertureui render-qml` draws it and fails on any QML error.

A desk:

```qml
import QtQuick
import Aperture

Desk {
    id: desk
    Component.onCompleted: arrive()

    Greeting { cellX: 1; lines: ["Good afternoon.", "Three things need you."]; date: "Monday, 30 November"; time: "14:28" }
    Plate {
        cellX: 1; cellY: 2; cellW: 3; cellH: 2
        index: "01"; title: "Today"; status: "Now"; tone: "accent"
        Entry { code: "13:00"; text: "Class"; end: "until 16:30"; now: true }
        Entry { code: "17:00"; text: "Laundry" }
    }
}
```

`Ap.qml`, `Symbols.qml` and `Pictograms.qml` are generated from `src/design/tokens.json`, `src/icons/` and `src/pictograms/`. Edit those and build again.
