// One line to type into, of the height of a control. While the assistant thinks about what was
// typed, a third of its lower edge runs along it in orange. take() gives it the keyboard.
//   Field { placeholder: "Ask GLaDOS"; symbol: "corner-down-left"; onAccepted: text => ask(text) }
import QtQuick

Rectangle {
    id: root

    property alias text: input.text
    property string placeholder
    /// A symbol after the text: the key that sends
    property string symbol
    property bool thinking: false
    signal accepted(string text)
    /// Escape: the field lets the keyboard go
    signal dismissed()
    readonly property bool typing: input.activeFocus

    /// Takes the keyboard, as a key that asks does: typed into without a click
    function take() { input.forceActiveFocus() }
    /// Lets the keyboard go without a word
    function release() { input.focus = false }

    implicitHeight: Ap.control
    implicitWidth: 6 * Ap.cell
    radius: Ap.radiusMd
    color: Ap.alpha(Ap.wallEdge, 0.55)
    border.width: Ap.lineHair
    border.color: input.activeFocus ? Ap.accent : Ap.borderStrong
    Behavior on border.color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
    clip: true

    TextInput {
        id: input
        anchors { left: parent.left; right: mark.visible ? mark.left : parent.right; leftMargin: Ap.space3; rightMargin: Ap.space3; verticalCenter: parent.verticalCenter }
        color: Ap.text
        selectionColor: Ap.accentSoft
        selectedTextColor: Ap.text
        font { family: Ap.sans; pixelSize: Ap.type.body.size }
        clip: true
        onAccepted: root.accepted(text)
        Keys.onEscapePressed: { input.focus = false; root.dismissed() }
    }
    Type {
        visible: input.text === ""
        anchors { left: input.left; right: input.right; verticalCenter: parent.verticalCenter }
        text: root.placeholder
        color: Ap.textMuted
    }
    Symbol {
        id: mark
        visible: root.symbol !== ""
        anchors { right: parent.right; rightMargin: Ap.space3; verticalCenter: parent.verticalCenter }
        name: root.symbol
    }
    Rectangle {
        id: run
        property real at: 0
        visible: root.thinking
        x: (parent.width + width) * at - width
        y: parent.height - height
        width: parent.width / 3
        height: Ap.lineBold
        radius: height / 2
        color: Ap.goPressed
        NumberAnimation on at { running: root.thinking && root.visible && !Ap.reducedMotion; from: 0; to: 1; duration: Ap.durLoop; loops: Animation.Infinite; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
    }
}
