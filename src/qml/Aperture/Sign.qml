// The sign of the facility, for a wall of things to look after: a large light numeral with its
// total, the state, the name with what it is, a few rows of measures and the row of pictograms.
// A wall of signs stands in a window where a list of rows would say too little.
//   Sign { number: 3; total: 8; name: "ci-01"; role: "Builds and tests"; status: "Building"; tone: "go"; running: true
//       names: networks; lit: ["development"]; near: ["core"]
//       Entry { text: "Memory"; end: "4.5 of 8 GiB"; endCode: true; Meter { value: 0.56; width: 96 } } }
// At most one sign of a wall runs: it carries the orange line. The numeral says the place in a
// series and is never coloured.
//
// It moves as a plate does: it resolves from dots as it rises onto its window, lifts off it
// under the pointer, and its pictograms give way to the pointer.
import QtQuick

Item {
    id: root

    property int number: 0
    property int total: 0
    /// The name, in mono: a machine, a service
    property string name
    /// What it is, in a few words
    property string role
    /// The state in a word, with its mark: accent, success, go, warning or error
    property string status
    property string tone
    property bool running: false
    /// The pictograms of the row, and which of them are lit and which near
    property var names: []
    property var lit: []
    property var near: []
    /// The rows under the name: measures as Entry with a Meter
    default property alias rows: measures.data
    /// Risen onto its window: 0 before it arrives, 1 standing
    property real shown: 1

    function two(n) { return n < 10 ? "0" + n : "" + n }

    implicitWidth: 4 * Ap.cell
    implicitHeight: 4 * Ap.cell
    opacity: Math.min(1, shown * 3)
    transform: Translate { x: lift.dx; y: lift.dy + 10 * (1 - root.shown) }
    layer.enabled: dots.running
    layer.effect: dots.effect

    Lift { id: lift; kind: "lift"; active: root.shown === 1 }
    Dots { id: dots }
    // It resolves as soon as it begins to rise, from its top left, where its numeral stands
    property bool risen: shown > 0
    onRisenChanged: if (risen) dots.resolve(0, 0)

    Shadow {
        kind: "piece"
        radius: Ap.radiusLg
        raise: lift.rise
        opacity: dots.running ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: Ap.ms(Ap.durBase) } }
    }
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Ap.surfaceRaised
        border.width: root.running ? Ap.lineBold : Ap.lineHair
        border.color: root.running ? Ap.go : Ap.border
    }

    Item {
        anchors { fill: parent; margins: Ap.space4 }

        Row {
            id: numeral
            spacing: 5
            Flip { id: figure; style: "figure"; text: root.two(root.number); Component.onCompleted: { face.font.pixelSize = 68; face.lineHeight = 60 } }
            Type { y: 38; visible: root.total > 0; style: "code"; text: "/" + root.two(root.total); color: Ap.textFaint }
        }
        Row {
            anchors { right: parent.right; top: parent.top; topMargin: 2 }
            spacing: 5
            Mark { anchors.verticalCenter: parent.verticalCenter; visible: root.tone !== "" || root.running; tone: root.tone; running: root.running }
            Type { anchors.verticalCenter: parent.verticalCenter; style: "caption"; text: root.status; color: root.tone === "go" ? Ap.goText : Ap.textMuted }
        }

        Column {
            y: numeral.height + Ap.space4
            width: parent.width
            Type { width: parent.width; style: "code"; font.pixelSize: 14; lineHeight: 20; font.weight: Font.Medium; text: root.name }
            Type { width: parent.width; style: "body"; lineHeight: 16; text: root.role; color: Ap.textMuted }
            Item { width: 1; height: Ap.space3 }
            Column { id: measures; width: parent.width }
        }

        PictogramRow {
            anchors { left: parent.left; bottom: parent.bottom }
            names: root.names
            lit: root.lit
            near: root.near
        }
    }
}
