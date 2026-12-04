// A member of the staff: a lens in a white housing with two lids. The colour says who speaks; the
// lids, the tilt and the light say how. A core has no body.
//   Core { persona: "glados"; mode: "speaking"; face: "sceptical"; size: 56 }
// GLaDOS has the one big light, the other six a ring with an arc.
import QtQuick
import QtQuick.Shapes

Item {
    id: root

    /// glados, alerts, news, backup, deploy, monitor or watchdog
    property string persona: "glados"
    /// idle, loading, speaking, fault or off
    property string mode: "idle"
    /// sceptical, pleased, alarmed, or none
    property string face: ""
    /// It neither breathes nor blinks: for a list of the staff, where nobody speaks
    property bool still: false
    property int size: 48
    /// The lids are held shut, whatever the mode: a core that has not opened its eye yet
    property bool closed: false
    /// How long the lids take to move
    property int lidTime: Ap.durBase

    readonly property color own: Ap["core" + persona.charAt(0).toUpperCase() + persona.slice(1)] || Ap.coreGlados
    readonly property color light: mode === "fault" ? Ap.coreFault : mode === "off" ? Ap.coreOff : own
    readonly property bool bigLight: persona === "glados"
    readonly property bool wide: mode === "fault" || face === "alarmed"
    readonly property bool shut: closed || mode === "off" || blinking
    property bool blinking: false
    readonly property bool alive: mode === "idle" && !still && !closed && visible && !Ap.reducedMotion && !Ap.resting

    /// How far each lid stands open, from the middle of the lens, on the grid of 48
    property real upper: shut ? 0 : wide ? 13.5 : face === "sceptical" ? 3.5 : 9.8
    property real lower: shut ? 0 : wide ? 13.5 : face === "pleased" ? 2.5 : 9.8
    Behavior on upper { NumberAnimation { duration: Ap.ms(root.blinking ? 40 : root.lidTime); easing.type: Easing.BezierSpline; easing.bezierCurve: root.blinking ? [0, 0, 1, 1, 1, 1] : Ap.easeSpring } }
    Behavior on lower { NumberAnimation { duration: Ap.ms(root.blinking ? 40 : root.lidTime); easing.type: Easing.BezierSpline; easing.bezierCurve: root.blinking ? [0, 0, 1, 1, 1, 1] : Ap.easeSpring } }

    implicitWidth: size
    implicitHeight: size

    // On a desk the lens looks at the pointer: its light leans towards it
    Lift { id: look; kind: "lean"; active: !root.shut && root.mode !== "off" }

    // While it waits, a core blinks every 6 to 12 seconds
    Timer {
        running: root.alive
        interval: 6000 + Math.random() * 6000
        repeat: true
        onTriggered: {
            interval = 6000 + Math.random() * 6000
            root.blinking = true
            open.restart()
        }
    }
    Timer { id: open; interval: 160; onTriggered: root.blinking = false }

    /// The part of the lens a lid covers: from the line `at` above (or below) the middle to the rim
    function lid(at, top) {
        const r = 16.3
        const d = Math.max(-r, Math.min(r, at))
        const half = Math.sqrt(r * r - d * d)
        const y = top ? 24 - d : 24 + d
        const big = d < 0 ? 1 : 0
        return top ? "M" + (24 - half) + " " + y + "A" + r + " " + r + " 0 " + big + " 1 " + (24 + half) + " " + y + "Z"
                   : "M" + (24 + half) + " " + y + "A" + r + " " + r + " 0 " + big + " 1 " + (24 - half) + " " + y + "Z"
    }
    function seam(at, top) {
        const half = Math.sqrt(Math.max(0, 16.3 * 16.3 - at * at))
        const y = top ? 24 - at : 24 + at
        return "M" + (24 - half) + " " + y + "L" + (24 + half) + " " + y
    }

    Item {
        width: 48
        height: 48
        scale: root.size / 48
        transformOrigin: Item.TopLeft

        Item {
            anchors.fill: parent
            rotation: root.face === "sceptical" ? -5 : root.face === "pleased" ? 6 : 0
            Behavior on rotation { NumberAnimation { duration: Ap.ms(Ap.durBase); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring } }

            // The housing, the ring around the lens, the glass
            Rectangle { anchors.fill: parent; radius: 14; color: Ap.coreShell; border.width: 1; border.color: Ap.coreLine }
            Rectangle { anchors.centerIn: parent; width: 36; height: 36; radius: 18; color: Ap.coreShell2 }
            Rectangle { anchors.centerIn: parent; width: 32.6; height: 32.6; radius: 16.3; color: Ap.coreGlass }

            // The big light of GLaDOS
            Item {
                anchors.fill: parent
                visible: root.bigLight
                // As far as the lens lets it: the light stays inside the glass
                transform: Translate { x: look.dx * 1.4; y: look.dy * 1.4 }
                Rectangle { anchors.centerIn: parent; width: 23; height: 23; radius: 11.5; color: root.light; opacity: 0.16 }
                Rectangle {
                    id: bulb
                    anchors.centerIn: parent
                    width: 14.8
                    height: 14.8
                    radius: 7.4
                    color: root.light
                    Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
                    scale: (root.wide ? 0.62 : 1) * (1 + 0.16 * glow.swell)
                    opacity: root.mode === "loading" ? 0.35 : glow.level
                    Behavior on opacity { enabled: root.mode === "loading"; NumberAnimation { duration: Ap.ms(Ap.durBase) } }
                }
                Rectangle { x: 20; y: 19.8; width: 3.2; height: 3.2; radius: 1.6; color: Ap.wallEdge; opacity: root.mode === "off" ? 0 : 0.45 }
            }

            // The ring with an arc of the other six
            Shape {
                anchors.fill: parent
                visible: !root.bigLight
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                    strokeColor: "transparent"
                    fillColor: Ap.alpha(root.light, 0.12)
                    PathAngleArc { centerX: 24; centerY: 24; radiusX: 14.4; radiusY: 14.4; startAngle: 0; sweepAngle: 360 }
                }
                ShapePath {
                    strokeColor: Ap.alpha(root.light, 0.2)
                    strokeWidth: 3
                    fillColor: "transparent"
                    PathAngleArc { centerX: 24; centerY: 24; radiusX: 11.4; radiusY: 11.4; startAngle: 0; sweepAngle: 360 }
                }
                ShapePath {
                    strokeColor: Ap.alpha(root.light, root.mode === "loading" ? 0.35 : glow.level)
                    strokeWidth: 3
                    fillColor: "transparent"
                    capStyle: ShapePath.RoundCap
                    PathAngleArc { centerX: 24; centerY: 24; radiusX: 11.4 * (1 + 0.04 * glow.swell); radiusY: 11.4 * (1 + 0.04 * glow.swell); startAngle: 0; sweepAngle: 198 }
                }
                ShapePath {
                    strokeColor: "transparent"
                    fillColor: root.light
                    PathAngleArc { centerX: 24; centerY: 24; radiusX: 1.55; radiusY: 1.55; startAngle: 0; sweepAngle: 360 }
                }
            }

            // While it works: a ring of dots that turns
            Item {
                anchors.fill: parent
                opacity: root.mode === "loading" ? 1 : 0
                visible: opacity > 0
                Behavior on opacity { NumberAnimation { duration: Ap.ms(Ap.durBase) } }
                RotationAnimator on rotation { running: root.mode === "loading" && root.visible && !Ap.reducedMotion; from: 0; to: 360; duration: Ap.durTurn; loops: Animation.Infinite }
                Repeater {
                    model: 8
                    Rectangle {
                        required property int index
                        x: 24 + 14.2 * Math.cos(index * Math.PI / 4) - 1
                        y: 24 + 14.2 * Math.sin(index * Math.PI / 4) - 1
                        width: 2
                        height: 2
                        radius: 1
                        color: root.light
                    }
                }
            }

            // The lids, the rim of the lens, the two screws
            Shape {
                anchors.fill: parent
                preferredRendererType: Shape.CurveRenderer
                rotation: root.face === "sceptical" && !root.shut ? 9 : 0
                Behavior on rotation { NumberAnimation { duration: Ap.ms(Ap.durBase); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring } }
                ShapePath { strokeColor: "transparent"; fillColor: Ap.coreShell; PathSvg { path: root.lid(root.upper, true) } }
                ShapePath { strokeColor: Ap.coreSeam; strokeWidth: 1; fillColor: "transparent"; PathSvg { path: root.seam(root.upper, true) } }
            }
            Shape {
                anchors.fill: parent
                preferredRendererType: Shape.CurveRenderer
                ShapePath { strokeColor: "transparent"; fillColor: Ap.coreShell; PathSvg { path: root.lid(root.lower, false) } }
                ShapePath { strokeColor: Ap.coreSeam; strokeWidth: 1; fillColor: "transparent"; PathSvg { path: root.seam(root.lower, false) } }
                ShapePath {
                    strokeColor: Ap.coreLine
                    strokeWidth: 1
                    fillColor: "transparent"
                    PathAngleArc { centerX: 24; centerY: 24; radiusX: 16.3; radiusY: 16.3; startAngle: 0; sweepAngle: 360 }
                }
            }
            Rectangle { x: 38.1; y: 38.1; width: 2.6; height: 2.6; radius: 1.3; color: Ap.coreSeam }
            Rectangle { x: 7.3; y: 7.3; width: 2.6; height: 2.6; radius: 1.3; color: Ap.coreSeam }
        }
    }

    // The light: it breathes while the core waits, swells while it speaks, blinks twice on a fault.
    // While the desk rests (Ap.resting) it neither breathes nor blinks.
    QtObject {
        id: glow
        /// How bright the light is (0 to 1), and how far it has swelled (0 to 1)
        property real level: 1
        property real swell: 0
    }
    SequentialAnimation {
        running: root.alive
        loops: Animation.Infinite
        // At rest the breath is let out before the light holds still
        alwaysRunToEnd: true
        onStopped: glow.level = 1
        NumberAnimation { target: glow; property: "level"; to: 0.6; duration: Ap.durBreath / 2; easing.type: Easing.InOutSine }
        NumberAnimation { target: glow; property: "level"; to: 1; duration: Ap.durBreath / 2; easing.type: Easing.InOutSine }
    }
    SequentialAnimation {
        running: root.mode === "speaking" && root.visible && !Ap.reducedMotion
        loops: Animation.Infinite
        onStopped: glow.swell = 0
        NumberAnimation { target: glow; property: "swell"; to: 1; duration: Ap.durBase; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
        NumberAnimation { target: glow; property: "swell"; to: 0; duration: Ap.durBase; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
    }
    SequentialAnimation {
        id: alarm
        loops: 2
        onStopped: glow.level = 1
        PropertyAction { target: glow; property: "level"; value: 0.2 }
        PauseAnimation { duration: Ap.ms(Ap.durBase / 2) }
        PropertyAction { target: glow; property: "level"; value: 1 }
        PauseAnimation { duration: Ap.ms(Ap.durBase / 2) }
    }
    onModeChanged: if (mode === "fault" && !Ap.reducedMotion) alarm.restart()
}
