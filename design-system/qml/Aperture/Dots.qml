// Something resolving from dots: a field of dots, each brightest in its middle, that grows from
// where you acted until the dots close into the thing itself. It is the mask of its parent's
// layer while it runs:
//   Plate { layer.enabled: dots.running; layer.effect: dots.effect; Dots { id: dots } }
//   dots.resolve(x, y)    from x, y in the parent, or from its middle without them
// The dots nearest the origin come first. With reduced motion the thing is simply there.
import QtQuick
import QtQuick.Effects

Item {
    id: root

    /// 0: only the brightest middles of the dots near the origin; 1: the whole thing
    property real progress: 1
    readonly property bool running: progress < 1
    property real originX: width / 2
    property real originY: height / 2
    /// Brighter while it resolves, as dots of light are
    readonly property real glow: 0.35 * (1 - progress)

    function resolve(x, y) {
        if (Ap.reducedMotion || width < 2 || height < 2) return
        originX = x === undefined ? width / 2 : x
        originY = y === undefined ? height / 2 : y
        field.requestPaint()
        progress = 0
        grow.restart()
    }
    function hide() { if (!Ap.reducedMotion) progress = 0 }

    readonly property Component effect: Component {
        MultiEffect {
            maskEnabled: true
            maskSource: field
            maskThresholdMin: 1 - root.progress
            maskSpreadAtMin: 0.12
            brightness: root.glow
        }
    }

    anchors.fill: parent
    z: -10

    NumberAnimation {
        id: grow
        target: root
        property: "progress"
        to: 1
        duration: Ap.ms(Ap.durResolve)
        easing.type: Easing.BezierSpline
        easing.bezierCurve: Ap.easeOut
    }

    Canvas {
        id: field
        anchors.fill: parent
        visible: false
        layer.enabled: true
        renderTarget: Canvas.Image
        // Painted for a resolve only: a plate that grows into a window changes its size every
        // frame, and a field of dots for each would hold up the whole desk
        onWidthChanged: if (root.running) requestPaint()
        onHeightChanged: if (root.running) requestPaint()
        onPaint: {
            const g = getContext("2d")
            g.clearRect(0, 0, width, height)
            const pitch = Ap.dot
            const far = Math.max(1, Math.hypot(Math.max(root.originX, width - root.originX), Math.max(root.originY, height - root.originY)))
            for (let y = pitch / 2; y < height + pitch; y += pitch) {
                for (let x = pitch / 2; x < width + pitch; x += pitch) {
                    // Nearer dots are brighter, so they cross the threshold first
                    const near = 1 - 0.7 * Math.hypot(x - root.originX, y - root.originY) / far
                    const dot = g.createRadialGradient(x, y, 0, x, y, pitch * 0.72)
                    dot.addColorStop(0, Qt.rgba(1, 1, 1, near))
                    dot.addColorStop(1, Qt.rgba(1, 1, 1, 0))
                    g.fillStyle = dot
                    g.fillRect(x - pitch, y - pitch, 2 * pitch, 2 * pitch)
                }
            }
        }
    }
}
