// A button: a pill of the height of a control. The plain one is a hair line; the one action of a
// view is filled orange (go).
//   Pill { text: "Deny"; onClicked: deny() }   Pill { text: "Approve"; go: true; onClicked: approve() }
import QtQuick

Rectangle {
    id: root

    property string text
    /// The one action of the view
    property bool go: false
    /// On smoked glass
    property bool onGlass: false
    /// A symbol before the word
    property string symbol
    signal clicked()

    implicitHeight: Ap.control
    implicitWidth: row.width + 2 * Ap.space3
    radius: height / 2
    opacity: enabled ? 1 : Ap.dimDisabled
    color: go ? (press.pressed ? Ap.goPressed : hover.hovered ? Ap.goHover : Ap.go)
              : !hover.hovered ? "transparent" : onGlass ? Ap.alpha(Ap.inkOnSmoke, 0.1) : Ap.surfaceRaised
    border.width: Ap.lineHair
    border.color: go ? color : onGlass ? Ap.alpha(Ap.inkOnSmoke, 0.3) : Ap.borderStrong
    Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    scale: press.pressed ? 0.96 : 1
    Behavior on scale { NumberAnimation { duration: Ap.ms(Ap.durInstant) } }
    transform: Translate { x: lean.dx; y: lean.dy + (press.pressed ? 1 : 0) }

    Lift { id: lean; kind: "lean" }

    Row {
        id: row
        anchors.centerIn: parent
        spacing: Ap.space2
        Symbol {
            visible: root.symbol !== ""
            anchors.verticalCenter: parent.verticalCenter
            name: root.symbol
            color: label.color
        }
        Type {
            id: label
            anchors.verticalCenter: parent.verticalCenter
            style: "body"
            font.weight: root.go ? Font.DemiBold : Font.Medium
            text: root.text
            color: root.go ? Ap.inkOnGo : root.onGlass ? Ap.inkOnSmoke : Ap.text
        }
    }
    HoverHandler { id: hover; enabled: root.enabled; cursorShape: Qt.PointingHandCursor }
    TapHandler { id: press; enabled: root.enabled; onTapped: root.clicked() }
}
