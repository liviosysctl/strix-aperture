// What a core says first on Desktop 0: its lens, one or two short lines, and the date. It is the
// only text that stands directly on the wall, on one long panel of its own. On arrival the lens
// fades in closed, its lids open,
// the lines write themselves from the left one after the other, and the date fades in.
//   Greeting { cellX: 1; lines: ["Good afternoon.", "Three things need you."]; date: "Monday, 30 November"; time: "14:28" }
import QtQuick

Item {
    id: root

    property int cellX: 1
    property int cellY: 0
    /// How many cells of the wall it speaks across: they are one panel, two cells high
    property int cellW: 8
    readonly property rect claim: Qt.rect(cellX, cellY, cellW, 2)
    property string persona: "glados"
    /// One or two sentences, each with its full stop
    property var lines: []
    property string date
    property string time
    /// The core speaks aloud
    property bool speaking: false

    readonly property Item desk: Ap.deskOf(root)
    /// How far the arrival has come, in milliseconds since it began; past the end at rest
    property real clock: 4000

    x: cellX * Ap.cell + Ap.space4
    y: cellY * Ap.cell + 30
    width: row.width
    height: row.height

    NumberAnimation { id: arrival; target: root; property: "clock"; from: 0; to: 4000; duration: 4000 }
    Connections {
        target: root.desk
        function onArriving() { if (!Ap.reducedMotion) arrival.restart() }
    }
    /// The share (0 to 1) of something that begins at `from` and takes `length`
    function part(from, length) { return Math.max(0, Math.min(1, (clock - from) / length)) }

    Row {
        id: row
        spacing: Ap.space4

        Core {
            persona: root.persona
            size: 56
            mode: root.speaking ? "speaking" : "idle"
            opacity: root.part(750, 300)
            closed: root.clock < 1050
            lidTime: root.clock < 2000 ? 460 : Ap.durBase
        }
        Column {
            Repeater {
                model: root.lines
                Item {
                    required property int index
                    required property string modelData
                    width: line.implicitWidth
                    height: line.height
                    Item {
                        width: parent.width * root.part(1450 + index * 350, 500)
                        height: parent.height
                        clip: true
                        Type { id: line; style: "greeting"; text: modelData; elide: Text.ElideNone }
                    }
                }
            }
            Row {
                topPadding: 7
                spacing: Ap.space2
                opacity: root.part(2200, 300)
                Type { style: "body"; lineHeight: 16; text: root.date; color: Ap.textMuted }
                Type { style: "code"; text: root.time; color: Ap.textMuted }
            }
        }
    }
}
