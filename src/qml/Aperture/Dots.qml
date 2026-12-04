// Something resolving from dots: a field of dots, each brightest in its middle, that grows from
// where you acted until the dots close into the thing itself. It is the effect of its parent's
// layer while it runs, a shader on the graphics card (dots.frag):
//   Plate { layer.enabled: dots.running; layer.effect: dots.effect; Dots { id: dots } }
//   dots.resolve(x, y)    from x, y in the parent, or from its middle without them
// The dots nearest the origin come first. With reduced motion the thing is simply there.
import QtQuick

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
        progress = 0
        grow.restart()
    }
    function hide() { if (!Ap.reducedMotion) progress = 0 }

    // The resolve runs on the graphics card (dots.frag): nothing is painted for it beforehand
    readonly property Component effect: Component {
        ShaderEffect {
            readonly property real progress: root.progress
            readonly property real pitch: Ap.dot
            readonly property real glow: root.glow
            readonly property point origin: Qt.point(root.originX, root.originY)
            readonly property size size: Qt.size(Math.max(1, root.width), Math.max(1, root.height))
            fragmentShader: Qt.resolvedUrl("dots.frag.qsb")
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
}
