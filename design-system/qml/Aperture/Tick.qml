// The tick box of a row: a task that is done, or an option that is chosen. It shows what it is
// told and says what the person wants; whoever holds the state changes it.
//   Tick { checked: task.done; onToggled: checked => task.done = checked }
import QtQuick
import QtQuick.Shapes

Rectangle {
    id: root

    property bool checked: false
    signal toggled(bool checked)

    implicitWidth: Ap.tick
    implicitHeight: Ap.tick
    radius: Ap.radiusSm
    color: checked ? Ap.line : "transparent"
    border.width: Ap.lineHair
    border.color: checked ? Ap.line : Ap.borderStrong
    Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    Behavior on border.color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    // It turns over to its other face, as a panel does
    property real angle: checked ? 180 : 0
    Behavior on angle { NumberAnimation { duration: Ap.ms(Ap.durFlip); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
    transform: Scale { origin.x: root.width / 2; xScale: Math.max(0.05, Math.abs(Math.cos(root.angle * Math.PI / 180))) }

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer
        scale: root.checked ? 1 : 0
        Behavior on scale { NumberAnimation { duration: Ap.ms(Ap.durFast); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring } }
        ShapePath {
            strokeColor: Ap.surface
            strokeWidth: 1.5
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { path: "M3.2 6.2L5.2 8.2L8.8 4.2" }
        }
    }

    // The box is small: what takes the pointer is the size of a control
    Item {
        anchors.centerIn: parent
        width: Ap.control
        height: Ap.control
        HoverHandler { cursorShape: Qt.PointingHandCursor }
        TapHandler { onTapped: root.toggled(!root.checked) }
    }
}
