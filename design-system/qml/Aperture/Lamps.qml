// The steps of something that takes a while, one short lamp for each: done in ink, the current
// one in orange, the rest unlit.
//   Lamps { count: 4; step: 2 }
import QtQuick

Row {
    id: root

    property int count: 4
    /// The step that runs now, counted from 1. 0: none has begun; count + 1: all are done.
    property int step: 0

    spacing: 3

    Repeater {
        model: root.count
        Rectangle {
            required property int index
            transform: Translate { x: give.dx; y: give.dy }
            Lift { id: give; kind: "give" }
            width: 13
            height: Ap.lineBold
            radius: height / 2
            color: index + 1 < root.step ? Ap.line : index + 1 === root.step ? Ap.goPressed : Ap.surfaceSunken
            Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
        }
    }
}
