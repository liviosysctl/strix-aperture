// Every component of the QML module on one sheet: Desktop 0 as a desk with its bar, and under it
// the staff, the states and the controls. `cargo apertureui render-qml` draws it to a picture and
// fails on any QML error.
import QtQuick
import Aperture

Item {
    id: root

    width: 19 * Ap.cell
    height: 11 * Ap.cell + sheet.height
    /// Open the plate with the larger view, for a picture of it
    property bool opened: false
    /// The pictograms, in the order of the rows on the signs
    readonly property var networks: ["management", "clients", "development", "media", "aperture", "core", "monitoring", "dmz"]

    Desk {
        id: desk
        width: parent.width
        height: 11 * Ap.cell

        Greeting { cellX: 1; lines: ["Good afternoon.", "Three things need you."]; date: "Monday, 30 November"; time: "14:28" }

        Plate {
            cellX: 1; cellY: 2; cellW: 3; cellH: 3; turn: 0
            index: "01"; title: "To-dos"; status: "4 open"
            Entry { checkable: true; checked: true; text: "Water the plants" }
            Entry { checkable: true; text: "Answer the letter" }
            Entry { checkable: true; text: "Renew the library card" }
            Entry { checkable: true; text: "Tidy the desk" }
            Entry { checkable: true; text: "Back up the phone" }
            Rule {}
            Entry { quiet: true; text: "Due this week"; end: "2"; endCode: true }
        }
        Plate {
            cellX: 4; cellY: 2; cellW: 3; cellH: 2; turn: 1
            index: "02"; title: "Today"; status: "Now"; tone: "accent"
            Entry { code: "13:00"; text: "Class"; end: "until 16:30"; now: true }
            Entry { code: "17:00"; text: "Laundry" }
            Entry { code: "19:30"; text: "A title that is too long for its row" }
        }
        Plate { cellX: 4; cellY: 4; cellW: 1; cellH: 1; turn: 2; Numeral { value: "17%"; unit: "CPU" } }
        Plate { cellX: 5; cellY: 4; cellW: 1; cellH: 1; turn: 3; Numeral { value: "7.4"; unit: "GiB" } }
        Plate { cellX: 6; cellY: 4; cellW: 1; cellH: 1; turn: 4; Numeral { value: "62%"; unit: "Disk" } }
        Plate {
            id: facility
            cellX: 7; cellY: 2; cellW: 4; cellH: 3; turn: 5
            index: "03"; title: "Facility"; status: "Online"; tone: "success"
            note: "Three instances in three networks"
            open: root.opened
            Item {
                width: parent.width
                height: 60
                Type { id: count; y: 4; style: "figure"; text: "03" }
                Column {
                    x: count.width + Ap.space3
                    anchors.verticalCenter: parent.verticalCenter
                    Type { style: "label"; text: "instances run" }
                    Type { style: "caption"; text: "in 3 of 8 networks"; color: Ap.textMuted }
                }
            }
            Entry { running: true; tone: "go"; text: "ci-01 builds"; Lamps { count: 4; step: 2 } }
            Rule {}
            Item { width: 1; height: 2 }
            PictogramRow { size: 24; names: root.networks; lit: ["management", "development", "core"] }
            more: Row {
                spacing: Ap.space4
                Sign {
                    number: 1; total: 3; name: "hv-01"; role: "Runs the others"; status: "Online"; tone: "success"
                    names: root.networks; lit: ["management"]
                    Entry { text: "Memory"; end: "7.4 of 32 GiB"; endCode: true; endWidth: 92; Meter { value: 0.23; width: 64 } }
                    Entry { text: "Processor"; end: "17 %"; endCode: true; endWidth: 92; Meter { value: 0.17; width: 64 } }
                }
                Sign {
                    number: 2; total: 3; name: "ci-01"; role: "Builds and tests"; status: "Building"; tone: "go"; running: true
                    names: root.networks; lit: ["development"]; near: ["core"]
                    Entry { text: "Memory"; end: "4.5 of 8 GiB"; endCode: true; endWidth: 92; Meter { value: 0.56; width: 64 } }
                    Entry { text: "Processor"; end: "62 %"; endCode: true; endWidth: 92; Meter { value: 0.62; width: 64 } }
                }
                Sign {
                    number: 3; total: 3; name: "prx-01"; role: "Way in to every service"; status: "Online"; tone: "success"
                    names: root.networks; lit: ["core"]; near: ["development", "media", "monitoring"]
                    Entry { text: "Memory"; end: "0.3 of 1 GiB"; endCode: true; endWidth: 92; Meter { value: 0.3; width: 64 } }
                    Entry { text: "Processor"; end: "4 %"; endCode: true; endWidth: 92; Meter { value: 0.04; width: 64 } }
                }
            }
        }
        Plate { cellX: 1; cellY: 5; cellW: 6; cellH: 1; turn: 6; Field { width: parent.width; placeholder: "Ask GLaDOS"; symbol: "corner-down-left" } }

        SmokedGlass {
            id: glass
            who: "GLaDOS asks for approval"; title: "Deploy to git-01"; code: "server-base, 3 commits"; asks: true
            opens: details
            Pill { text: "Deny"; onGlass: true }
            Pill { text: "Approve"; go: true }
        }
        Plate {
            id: details
            origin: glass
            windowW: 9; windowH: 5
            title: "Deploy to git-01"; status: "Waits for you"; tone: "go"
            more: Column {
                Pair { label: "Target"; value: "git-01"; code: true }
                Entry { width: 4 * Ap.cell; checkable: true; option: true; checked: true; text: "Restart the service" }
            }
        }

        // The bar: single pieces in the first column of cells
        Column {
            x: (Ap.cell - Ap.control) / 2
            y: Ap.space2
            spacing: Ap.space2
            Piece {
                PieceKey { Mark { tone: "accent"; size: 16 } }
                PieceKey { pressable: true; Symbol { name: "search" } }
            }
            Piece {
                PieceKey {
                    Column {
                        spacing: 7
                        Repeater {
                            model: 5
                            Rectangle { required property int index; anchors.horizontalCenter: parent.horizontalCenter; width: 5; height: index === 0 ? 18 : 5; radius: 2.5; color: index === 0 ? Ap.accent : Ap.borderStrong }
                        }
                    }
                }
            }
            Piece { PieceKey { Type { style: "clock"; text: "14\n28"; horizontalAlignment: Text.AlignHCenter } } }
            Piece {
                PieceKey { pressable: true; Symbol { name: "wifi" } }
                PieceKey { pressable: true; open: true; Symbol { name: "volume-2" } }
            }
        }
    }

    Rectangle {
        id: sheet
        y: desk.height
        width: parent.width
        height: 274
        color: Ap.background

        Row {
            x: Ap.space5
            y: Ap.space5
            spacing: Ap.space5
            Repeater {
                model: ["glados", "alerts", "news", "backup", "deploy", "monitor", "watchdog"]
                Column {
                    required property string modelData
                    spacing: Ap.space2
                    Core { persona: modelData; still: true }
                    Type { style: "caption"; text: modelData; color: Ap.textMuted }
                }
            }
            Repeater {
                model: [["idle", ""], ["loading", ""], ["speaking", ""], ["fault", ""], ["off", ""], ["idle", "sceptical"], ["idle", "pleased"], ["idle", "alarmed"]]
                Column {
                    required property var modelData
                    spacing: Ap.space2
                    Core { persona: "glados"; mode: modelData[0]; face: modelData[1] }
                    Type { style: "caption"; text: modelData[1] || modelData[0]; color: Ap.textMuted }
                }
            }
            Core { persona: "news"; mode: "loading" }
        }
        Row {
            x: Ap.space5
            y: 132
            spacing: Ap.space5
            Repeater {
                model: [["success", "Online"], ["accent", "Now"], ["go", "Running"], ["", "Waiting"], ["warning", "Due"], ["error", "Failed"]]
                Row {
                    required property var modelData
                    spacing: 5
                    Mark { anchors.verticalCenter: parent.verticalCenter; tone: modelData[0]; running: modelData[0] === "go" }
                    Type { style: "caption"; text: modelData[1]; color: modelData[0] === "go" ? Ap.goText : Ap.textMuted }
                }
            }
            Wave { on: true }
            Wave {}
            Wave { on: true; levels: [0.2, 0.9, 0.5, 1, 0.3] }
            Lamps { anchors.verticalCenter: parent.verticalCenter; count: 4; step: 5 }
            Meter { anchors.verticalCenter: parent.verticalCenter; value: 0.62; width: 120 }
            Tick { anchors.verticalCenter: parent.verticalCenter; checked: true }
            Tick { anchors.verticalCenter: parent.verticalCenter }
            Expand {}
        }
        Row {
            x: Ap.space5
            y: 176
            spacing: Ap.space3
            Pill { text: "Approve"; go: true }
            Pill { text: "Deny" }
            Pill { text: "Check again"; symbol: "refresh-cw" }
            Pill { text: "Deny"; enabled: false }
            Field { width: 260; placeholder: "Ask GLaDOS"; symbol: "corner-down-left" }
            Field { width: 260; text: "When did the last backup run?"; thinking: true }
            Pair { label: "Move"; value: "214 files" }
            Repeater {
                model: ["calendar", "server", "message-square", "shield-check", "git-branch", "thermometer", "maximize-2", "circle-question-mark"]
                Symbol { required property string modelData; anchors.verticalCenter: parent.verticalCenter; name: modelData }
            }
        }
        Row {
            x: Ap.space5
            y: 224
            spacing: Ap.space5
            PictogramRow { names: root.networks; lit: root.networks }
            PictogramRow { names: root.networks; near: root.networks }
            PictogramRow { names: root.networks }
            Expand { large: true; open: true }
            Chord { keys: "Super Alt 3"; text: "Open Facility"; shown: 1 }
        }
    }
}
