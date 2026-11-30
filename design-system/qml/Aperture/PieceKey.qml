// One part of a bar piece: a symbol, the dots of the desktops, the clock. With `pressable` it is
// a button that lights under the pointer and stays lit while what it opened is open.
//   PieceKey { pressable: true; open: panel.visible; onClicked: panel.toggle(); Symbol { name: "bell" } }
import QtQuick

Item {
    id: root

    default property alias content: holder.data
    property bool pressable: false
    /// What it opened is open
    property bool open: false
    readonly property bool hovered: hover.hovered
    /// Under the pointer, while what it opened is open, and the hair line to its neighbour. A host
    /// that shows the bar in another theme gives its own.
    property color lit: Ap.surfaceRaised
    property color openFill: Ap.accentSoft
    property color rule: Ap.border
    signal clicked()
    /// The wheel turned over it: up is positive
    signal wheeled(int delta)

    width: parent ? parent.width : Ap.control - 2
    height: Math.max(width, holder.childrenRect.height + 10)

    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusMd - 1
        // Square where it meets a neighbour in the same piece
        topLeftRadius: root.y > 0 ? 0 : radius
        topRightRadius: root.y > 0 ? 0 : radius
        bottomLeftRadius: root.parent && root.y + root.height < root.parent.height ? 0 : radius
        bottomRightRadius: root.parent && root.y + root.height < root.parent.height ? 0 : radius
        color: root.open ? root.openFill : root.pressable && hover.hovered ? root.lit : "transparent"
        Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    }
    Rectangle { visible: root.y > 0; width: parent.width; height: Ap.lineHair; color: root.rule }

    Item {
        id: holder
        anchors.centerIn: parent
        width: childrenRect.width
        height: childrenRect.height
        scale: press.pressed ? 0.94 : 1
        Behavior on scale { NumberAnimation { duration: Ap.ms(Ap.durInstant) } }
    }
    HoverHandler { id: hover; enabled: root.pressable; cursorShape: Qt.PointingHandCursor }
    TapHandler { id: press; enabled: root.pressable; onTapped: root.clicked() }
    WheelHandler {
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: event => { if (event.angleDelta.y !== 0) root.wheeled(event.angleDelta.y) }
    }
}
