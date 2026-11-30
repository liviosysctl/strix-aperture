// A Lucide symbol as a line of 1.25px at any size, in the colour given:
//   Symbol { name: "search"; color: Ap.textMuted }
// Symbols.paths lists the names.
import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property string name
    property int size: Ap.icon
    property color color: Ap.textMuted
    /// Line width in pixels on screen
    property real stroke: 1.25

    implicitWidth: size
    implicitHeight: size

    Shape {
        width: 24
        height: 24
        scale: root.size / 24
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeColor: root.color
            strokeWidth: root.stroke * 24 / root.size
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { path: Symbols.path(root.name) }
        }
    }
}
