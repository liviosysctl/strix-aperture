// The button that opens a plate, or what a core asks, to the size of a window, and closes it
// again. Only what has more to show carries it.
//   Expand { open: plate.open; onClicked: plate.open = !plate.open }
import QtQuick

Rectangle {
    id: root

    property bool open: false
    /// On smoked glass
    property bool onGlass: false
    signal clicked()

    implicitWidth: 18
    implicitHeight: 18
    radius: Ap.radiusSm
    color: !hover.hovered ? "transparent" : onGlass ? Ap.alpha(Ap.inkOnSmoke, 0.14) : Ap.surfaceSunken
    Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    scale: press.pressed ? 0.94 : 1
    Behavior on scale { NumberAnimation { duration: Ap.ms(Ap.durInstant) } }

    Symbol {
        anchors.centerIn: parent
        name: root.open ? "minimize-2" : "maximize-2"
        size: 12
        stroke: 1.1
        color: root.onGlass ? (hover.hovered ? Ap.inkOnSmoke : Ap.inkOnSmokeMuted) : (hover.hovered ? Ap.text : Ap.textMuted)
    }

    // The button is small: what takes the pointer is the size of a control
    Item {
        anchors.centerIn: parent
        width: Ap.control
        height: Ap.control
        HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
        TapHandler { id: press; onTapped: root.clicked() }
    }
}
