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
            cellX: 7; cellY: 2; cellW: 3; cellH: 3; turn: 5
            index: "03"; title: "Facility"; status: "Online"; tone: "success"
            open: root.opened
            Entry { code: "hv-01"; Meter { value: 0.17 } }
            Entry { code: "git-01"; Meter { value: 0.06 } }
            Entry { code: "ci-01"; Meter { value: 0.62 } }
            Entry { code: "mon-01"; Meter { value: 0.11 } }
            Entry { code: "prx-01"; Meter { value: 0.04 } }
            Rule {}
            Entry { running: true; tone: "go"; text: "Building"; Lamps { count: 4; step: 2 } }
            more: Column {
                width: 4 * Ap.cell
                Type { style: "label"; text: "Processor" }
                Entry { code: "hv-01"; end: "17%"; endCode: true }
                Entry { code: "ci-01"; end: "62%"; endCode: true }
                Pair { label: "Checked at"; value: "14:28"; code: true }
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
        height: 232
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
    }
}
