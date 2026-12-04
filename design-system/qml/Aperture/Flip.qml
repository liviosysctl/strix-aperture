// Text that turns over when it changes, like the flaps of a departure board: the old text folds
// to its edge, the new one unfolds from it. For figures that change: a clock, a count, a numeral.
//   Flip { style: "numeral"; text: "17%" }
import QtQuick

Item {
    id: root

    property string text
    property string style: "body"
    property color color: Ap.text
    /// The text that stands now; it follows `text` at the edge of the turn
    property string shown: text
    /// The text item, for a size of its own
    readonly property alias face: face

    implicitWidth: face.implicitWidth
    implicitHeight: face.implicitHeight

    onTextChanged: {
        if (Ap.reducedMotion || shown === "") { shown = text; return }
        turn.restart()
    }

    Type {
        id: face
        style: root.style
        text: root.shown
        color: root.color
        transform: Scale { id: fold; origin.y: face.height / 2; yScale: 1 }
    }
    // A shadow falls across the flap while it stands on its edge
    Rectangle {
        anchors.fill: face
        color: Ap.smoke
        opacity: 0.18 * (1 - fold.yScale)
        visible: opacity > 0.01
    }

    SequentialAnimation {
        id: turn
        NumberAnimation { target: fold; property: "yScale"; to: 0; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
        ScriptAction { script: root.shown = root.text }
        NumberAnimation { target: fold; property: "yScale"; to: 1; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
    }
}
