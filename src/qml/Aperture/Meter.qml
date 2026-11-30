// A share of a whole as a line 2px high with round ends: the filled part in ink, the rest sunken.
//   Meter { value: 0.17 }                      44px wide, for the end of a row
//   Meter { value: 0.62; width: parent.width }
import QtQuick

Rectangle {
    id: root

    /// From 0 to 1
    property real value: 0
    /// It fills from nothing when the plate it stands on arrives
    property real filled: 1

    implicitWidth: 44
    implicitHeight: Ap.lineBold
    radius: height / 2
    color: Ap.surfaceSunken

    Rectangle {
        width: parent.width * Math.max(0, Math.min(1, root.value)) * root.filled
        height: parent.height
        radius: height / 2
        color: Ap.line
        Behavior on width { NumberAnimation { duration: Ap.ms(Ap.durSlow); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut } }
    }
}
