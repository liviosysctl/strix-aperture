// The voice of a core, beside its lens or its name: five dots at rest, five bars that move while
// it speaks aloud. With levels (0 to 1 for each bar) it shows the loudness of the voice; without,
// each bar swings by itself, out of step with its neighbours.
//   Wave { on: assistant.speaking; levels: assistant.loudness }
import QtQuick

Row {
    id: root

    property bool on: false
    property var levels: null
    /// On smoked glass
    property bool onGlass: false

    readonly property color ink: onGlass ? (on ? Ap.inkOnSmoke : Ap.inkOnSmokeMuted) : (on ? Ap.line : Ap.borderStrong)
    // How high each bar swings, and how far into its swing it starts
    readonly property var swing: [[7, 0.33], [13, 0.86], [9, 0.28], [14, 0.17], [6, 0.92]]

    height: 14
    spacing: 2

    Repeater {
        model: 5
        Item {
            id: bar
            required property int index
            /// From 0 (a dot) to 1 (as high as it swings)
            property real swung: 0
            readonly property bool free: root.on && !root.levels && !Ap.reducedMotion
            readonly property real level: root.on && root.levels ? Math.max(0, Math.min(1, root.levels[index % root.levels.length] || 0)) : -1
            width: Ap.lineBold
            height: root.height

            SequentialAnimation on swung {
                running: bar.free && root.visible
                loops: Animation.Infinite
                NumberAnimation { from: root.swing[bar.index][1]; to: 1; duration: Ap.durSlow * (1 - root.swing[bar.index][1]); easing.type: Easing.InOutSine }
                NumberAnimation { to: 0; duration: Ap.durSlow; easing.type: Easing.InOutSine }
                NumberAnimation { to: root.swing[bar.index][1]; duration: Ap.durSlow * root.swing[bar.index][1]; easing.type: Easing.InOutSine }
            }
            onFreeChanged: if (!free) swung = 0

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width
                height: bar.level >= 0 ? Ap.lineBold + 12 * bar.level : Ap.lineBold + (root.swing[bar.index][0] - Ap.lineBold) * bar.swung
                radius: width / 2
                color: root.ink
                Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
            }
        }
    }
}
