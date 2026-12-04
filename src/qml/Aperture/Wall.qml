// The ground of Desktop 0: a wall of pale panels of mixed sizes, lights along its top edge.
// Everything else stands in front of it. arrive() switches the lights on: the room starts dim, the
// lights flicker on from left to right and the panels turn to the room in a wave from the bar.
//   Wall { anchors.fill: parent; desk: theDesk }
//
// On a desk the wall answers the pointer: the panels near it lift a little and catch light, a
// press sends a pulse of light through them, and while a window is open they turn their backs
// to the room in a wave from it, and turn back when it closes.
import QtQuick

Item {
    id: root

    /// The desk it is the wall of: its pointer and its waves
    property Item desk: null
    readonly property QtObject pointer: desk ? desk.pointer : null

    readonly property int columns: Math.ceil(width / Ap.cell)
    readonly property int rows: Math.ceil(height / Ap.cell)
    /// The cells that something mounted on the wall takes, each column, row, width and height:
    /// the wall puts one panel under each, so no seam runs behind a plate
    property var claims: []
    /// The panels of this wall: first one under every claim, then the field of Ap.wall, repeated,
    /// wherever a panel of it is still free, and single rows of cells for what is left
    readonly property var panels: {
        const all = []
        const taken = new Array(columns * rows).fill(false)
        const free = (x, y, w, h) => {
            for (let r = Math.max(0, y); r < Math.min(rows, y + h); r++)
                for (let c = Math.max(0, x); c < Math.min(columns, x + w); c++)
                    if (taken[r * columns + c]) return false
            return true
        }
        const take = (x, y, w, h) => {
            for (let r = Math.max(0, y); r < Math.min(rows, y + h); r++)
                for (let c = Math.max(0, x); c < Math.min(columns, x + w); c++) taken[r * columns + c] = true
            all.push([x, y, w, h])
        }
        for (const c of claims)
            if (c[0] < columns && c[1] < rows && free(c[0], c[1], c[2], c[3])) take(c[0], c[1], c[2], c[3])
        for (let top = 0; top < rows; top += Ap.wall.rows)
            for (let left = 0; left < columns; left += Ap.wall.columns)
                for (const p of Ap.wall.panels)
                    if (left + p[0] < columns && top + p[1] < rows && free(left + p[0], top + p[1], p[2], p[3])) take(left + p[0], top + p[1], p[2], p[3])
        for (let r = 0; r < rows; r++)
            for (let c = 0; c < columns; c++) {
                if (taken[r * columns + c]) continue
                let w = 1
                while (w < 3 && c + w < columns && !taken[r * columns + c + w]) w++
                take(c, r, w, 1)
            }
        return all
    }

    function arrive() {
        if (Ap.reducedMotion) return
        dimming.restart()
        lighting()
        // The panels turn to the room from the bar, once the first lights are on
        turning(0, height / 2, 320)
    }
    signal lighting()
    /// Every panel turns to its face (front) or its back, when a wave from x, y reaches it
    signal turning(real x, real y, int after)
    signal backing(real x, real y)
    signal pulsing(real x, real y)

    Connections {
        target: root.desk
        function onWave(x, y, kind) {
            if (Ap.reducedMotion) return
            if (kind === "pulse") root.pulsing(x, y)
            else if (kind === "turn") root.backing(x, y)
            else if (kind === "face") root.turning(x, y, 0)
        }
    }

    clip: true
    // The wall is drawn once into a picture of its own and only again when a panel moves: a lamp
    // or a lens that moves on the desk then costs one picture, not every panel again
    layer.enabled: true

    Rectangle { anchors.fill: parent; color: Ap.wallSeam }

    Repeater {
        model: root.panels
        Item {
            id: panel
            required property var modelData
            x: modelData[0] * Ap.cell + 1
            y: modelData[1] * Ap.cell + 1
            width: modelData[2] * Ap.cell - 2
            height: modelData[3] * Ap.cell - 2

            /// How near the pointer is, within reach: the panel lifts and catches light
            readonly property real near: {
                const p = root.pointer
                if (!p || !p.over || Ap.reducedMotion) return 0
                const dx = Math.max(x - p.x, 0, p.x - x - width)
                const dy = Math.max(y - p.y, 0, p.y - y - height)
                return Math.max(0, 1 - Math.hypot(dx, dy) / Ap.reach)
            }
            property real lit: near * near
            Behavior on lit { enabled: !Ap.reducedMotion; SpringAnimation { spring: Ap.spring; damping: Ap.damping; epsilon: 0.004 } }
            /// A pulse passing: 0 to 1 and back
            property real flash: 0
            /// How far it has turned: 0 shows its face, 180 its back
            property real angle: 0
            readonly property bool back: angle > 90

            function from(px, py) { return Math.hypot(x + width / 2 - px, y + height / 2 - py) / Ap.wave }

            scale: 1 + 0.014 * lit - 0.02 * flash
            z: lit > 0.01 ? 1 : 0
            transform: Scale { origin.x: panel.width / 2; xScale: Math.max(0.02, Math.abs(Math.cos(panel.angle * Math.PI / 180))) }

            // The face: pale, lighter at the top, a hair of light on its upper and left edge
            Rectangle {
                anchors.fill: parent
                visible: !panel.back
                radius: Ap.radiusLg
                gradient: Gradient {
                    GradientStop { position: 0; color: Ap.wallPanel }
                    GradientStop { position: 1; color: Ap.wallPanelShade }
                }
                Rectangle { x: parent.radius; width: parent.width - 2 * parent.radius; height: 1; color: Ap.wallEdge }
                Rectangle { y: parent.radius; width: 1; height: parent.height - 2 * parent.radius; color: Ap.wallEdge }
                // Light it catches from the pointer and from a pulse
                Rectangle {
                    anchors.fill: parent
                    radius: Ap.radiusLg
                    color: Ap.wallEdge
                    opacity: 0.55 * panel.lit + 0.8 * panel.flash
                    visible: opacity > 0.01
                }
            }
            // The back: darker, with the frame that holds the panel
            Rectangle {
                anchors.fill: parent
                visible: panel.back
                radius: Ap.radiusLg
                gradient: Gradient {
                    GradientStop { position: 0; color: Ap.wallPanelShade }
                    GradientStop { position: 1; color: Ap.wallSeam }
                }
                Rectangle {
                    anchors { fill: parent; margins: 7 }
                    radius: Ap.radiusMd
                    color: "transparent"
                    border.width: 1
                    border.color: Ap.alpha(Ap.wallEdge, 0.55)
                }
            }
            // A shadow falls across it while it stands on its edge
            Rectangle {
                anchors.fill: parent
                radius: Ap.radiusLg
                color: Ap.smoke
                opacity: 0.25 * Math.sin(panel.angle * Math.PI / 180)
                visible: opacity > 0.01
            }

            SequentialAnimation {
                id: pulse
                PauseAnimation { id: pulseWait; duration: 0 }
                NumberAnimation { target: panel; property: "flash"; to: 1; duration: Ap.durFast; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
                NumberAnimation { target: panel; property: "flash"; to: 0; duration: Ap.durSlow; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
            }
            SequentialAnimation {
                id: turn
                property real to: 0
                PauseAnimation { id: turnWait; duration: 0 }
                NumberAnimation { target: panel; property: "angle"; to: turn.to; duration: Ap.durFlip; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
            }
            Connections {
                target: root
                function onPulsing(px, py) {
                    pulseWait.duration = panel.from(px, py)
                    pulse.restart()
                }
                function onBacking(px, py) {
                    turnWait.duration = panel.from(px, py)
                    turn.to = 180
                    turn.restart()
                }
                function onTurning(px, py, after) {
                    if (after > 0) panel.angle = 180
                    turnWait.duration = after + panel.from(px, py)
                    turn.to = 0
                    turn.restart()
                }
            }
        }
    }

    // Light comes from above: the wall falls off by a tenth towards the floor
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.5; color: Ap.alpha(Ap.smoke, 0) }
            GradientStop { position: 1; color: Ap.alpha(Ap.smoke, 0.1) }
        }
    }

    // The room before its lights are on
    Rectangle {
        id: dim
        anchors.fill: parent
        color: Ap.smoke
        opacity: 0
        SequentialAnimation {
            id: dimming
            PropertyAction { target: dim; property: "opacity"; value: Ap.dimLights }
            PauseAnimation { duration: 144 }
            PropertyAction { target: dim; property: "opacity"; value: 0.14 }
            PauseAnimation { duration: 96 }
            PropertyAction { target: dim; property: "opacity"; value: 0.34 }
            PauseAnimation { duration: 128 }
            PropertyAction { target: dim; property: "opacity"; value: 0.08 }
            PauseAnimation { duration: 96 }
            PropertyAction { target: dim; property: "opacity"; value: 0.22 }
            NumberAnimation { target: dim; property: "opacity"; to: 0; duration: 336 }
        }
    }

    // The lights: two cells wide, one every three cells, from the third cell on
    Repeater {
        model: Math.max(0, Math.floor((Math.floor(root.width / Ap.cell) - 1) / 3))
        Item {
            id: light
            required property int index
            x: (2 + 3 * index) * Ap.cell + 1
            width: 2 * Ap.cell - 2
            height: 44

            Rectangle {
                width: parent.width
                height: parent.height
                gradient: Gradient {
                    GradientStop { position: 0; color: Ap.alpha(Ap.wallEdge, 0.5) }
                    GradientStop { position: 1; color: Ap.alpha(Ap.wallEdge, 0) }
                }
            }
            Rectangle { width: parent.width; height: 4; bottomLeftRadius: Ap.radiusSm; bottomRightRadius: Ap.radiusSm; color: Ap.wallEdge }

            SequentialAnimation {
                id: flicker
                PropertyAction { target: light; property: "opacity"; value: 0 }
                PauseAnimation { duration: 50 + light.index * Ap.staggerLight }
                PauseAnimation { duration: Ap.durLights * 0.3 }
                PropertyAction { target: light; property: "opacity"; value: 1 }
                PauseAnimation { duration: Ap.durLights * 0.15 }
                PropertyAction { target: light; property: "opacity"; value: 0.15 }
                PauseAnimation { duration: Ap.durLights * 0.17 }
                PropertyAction { target: light; property: "opacity"; value: 1 }
                PauseAnimation { duration: Ap.durLights * 0.12 }
                PropertyAction { target: light; property: "opacity"; value: 0.5 }
                PauseAnimation { duration: Ap.durLights * 0.26 }
                PropertyAction { target: light; property: "opacity"; value: 1 }
            }
            Connections {
                target: root
                function onLighting() { flicker.restart() }
            }
        }
    }
}
