// The ground of Desktop 0: a wall of pale panels of mixed sizes, lights along its top edge.
// Everything else stands in front of it. arrive() switches the lights on: the room starts dim and
// the lights flicker on from left to right.
//   Wall { anchors.fill: parent }
import QtQuick

Item {
    id: root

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
    }
    signal lighting()

    clip: true

    Rectangle { anchors.fill: parent; color: Ap.wallSeam }

    Repeater {
        model: root.panels
        Rectangle {
            required property var modelData
            x: modelData[0] * Ap.cell + 1
            y: modelData[1] * Ap.cell + 1
            width: modelData[2] * Ap.cell - 2
            height: modelData[3] * Ap.cell - 2
            radius: Ap.radiusLg
            gradient: Gradient {
                GradientStop { position: 0; color: Ap.wallPanel }
                GradientStop { position: 1; color: Ap.wallPanelShade }
            }
            // A hair of light on the upper and the left edge
            Rectangle { x: parent.radius; width: parent.width - 2 * parent.radius; height: 1; color: Ap.wallEdge }
            Rectangle { y: parent.radius; width: 1; height: parent.height - 2 * parent.radius; color: Ap.wallEdge }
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
