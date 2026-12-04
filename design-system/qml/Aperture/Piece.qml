// One piece of the bar of Desktop 0: a small clear plate of the width of a control, standing on
// the wall by itself. What belongs together shares one piece, each part a PieceKey, parted by a
// hair line.
//   Piece { PieceKey { Symbol { name: "wifi" } onClicked: … } PieceKey { Symbol { name: "volume-2" } } }
import QtQuick

Item {
    id: root

    default property alias content: column.data
    /// The glass and its hair line. A host that shows the bar in another theme gives its own.
    property color glass: Ap.wallEdge
    property color edge: Ap.wallEdge

    implicitWidth: Ap.control
    implicitHeight: column.height + 2
    transform: Translate { x: lean.dx; y: lean.dy }

    Lift { id: lean; kind: "lean" }

    Shadow { kind: "piece"; radius: Ap.radiusMd }
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusMd
        border.width: Ap.lineHair
        border.color: root.edge
        gradient: Gradient {
            GradientStop { position: 0; color: Ap.alpha(root.glass, 0.9) }
            GradientStop { position: 1; color: Ap.alpha(root.glass, Ap.plateGlass) }
        }
    }
    Column {
        id: column
        x: 1
        y: 1
        width: parent.width - 2
    }
}
