// The shadow under a plate, a bar piece or smoked glass. It fills the item it is put in, behind
// everything else:
//   Shadow { kind: "plate"; radius: Ap.radiusLg }
import QtQuick
import QtQuick.Effects

Item {
    id: root

    /// plate, piece or smoke
    property string kind: "plate"
    property real radius: Ap.radiusLg
    /// How far the item has risen off the wall (Lift.rise): the shadow falls further and softer
    property real raise: 0

    // How far the shadow falls, how soft it is, how much smaller than the item, how dark
    readonly property var cast: ({ plate: [14, 22, 12, 0.45], piece: [9, 14, 9, 0.45], smoke: [14, 30, 10, 0.55] })[kind]

    anchors.fill: parent
    z: -1

    RectangularShadow {
        anchors { fill: parent; margins: root.cast[2] }
        radius: Math.max(0, root.radius - root.cast[2])
        offset.y: root.cast[0] * (1 + 0.7 * root.raise)
        blur: root.cast[1] * (1 + 0.6 * root.raise)
        color: Ap.alpha(Ap.smoke, root.cast[3] * (1 + 0.25 * root.raise))
    }
    // The close shadow that sets a plate off the wall; smoked glass is dark enough without it
    RectangularShadow {
        visible: root.kind !== "smoke"
        anchors.fill: parent
        radius: root.radius
        offset.y: 1
        blur: 2
        color: Ap.alpha(Ap.smoke, 0.16)
    }
}
