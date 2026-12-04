// The mark of a state: an oval of eight segments around a faint tint, beside its word. While
// something runs, the segments travel round the oval and the tint is gone; that is the only
// loader of the system.
//   Mark { tone: "success" }   Mark { tone: "go"; running: true }
import QtQuick
import QtQuick.Shapes

Item {
    id: root

    /// accent, success, go, warning, error, or none for a state at rest
    property string tone: ""
    property bool running: false
    /// Its height; it is three fifths as wide
    property int size: 12

    readonly property color ink: ({ accent: Ap.accent, success: Ap.success, go: Ap.goPressed, warning: Ap.warning, error: Ap.error })[tone] || Ap.textMuted

    implicitWidth: Math.round(size * 0.6)
    implicitHeight: size

    /// How far the segments have travelled, in turns
    property real turned: 0
    NumberAnimation on turned {
        running: root.running && root.visible && !Ap.reducedMotion && !Ap.resting
        from: 0
        to: 1
        duration: Ap.durTurn
        loops: Animation.Infinite
        // At rest the segments finish their round and stand where they began
        alwaysRunToEnd: true
    }

    // The oval on a grid of 12 by 20. Its segments are equally long, so their angles are not
    // equally wide: where along the oval a share of its length lies is looked up once.
    readonly property real rx: 4.6
    readonly property real ry: 8.6
    readonly property var lengths: {
        const steps = 96
        const table = [0]
        let before = [6 + rx, 10]
        for (let n = 1; n <= steps; n++) {
            const angle = 2 * Math.PI * n / steps
            const point = [6 + rx * Math.cos(angle), 10 + ry * Math.sin(angle)]
            table.push(table[n - 1] + Math.hypot(point[0] - before[0], point[1] - before[1]))
            before = point
        }
        return table
    }
    /// The angle at a share (0 to 1) of the length of the oval
    function angleAt(share) {
        const steps = lengths.length - 1
        const wanted = (share - Math.floor(share)) * lengths[steps]
        let n = 1
        while (n < steps && lengths[n] < wanted) n++
        const part = (wanted - lengths[n - 1]) / (lengths[n] - lengths[n - 1])
        return 2 * Math.PI * (n - 1 + part) / steps
    }
    readonly property string segments: {
        let path = ""
        for (let n = 0; n < 8; n++) {
            const from = angleAt((n + turned) / 8)
            const to = angleAt((n + turned + 0.72) / 8)
            path += "M" + (6 + rx * Math.cos(from)).toFixed(3) + " " + (10 + ry * Math.sin(from)).toFixed(3)
                + "A" + rx + " " + ry + " 0 0 1 " + (6 + rx * Math.cos(to)).toFixed(3) + " " + (10 + ry * Math.sin(to)).toFixed(3)
        }
        return path
    }

    Shape {
        width: 12
        height: 20
        scale: root.size / 20
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeColor: "transparent"
            fillColor: Ap.alpha(root.ink, root.running ? 0 : 0.18)
            Behavior on fillColor { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
            PathAngleArc { centerX: 6; centerY: 10; radiusX: root.rx; radiusY: root.ry; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
            strokeColor: root.ink
            strokeWidth: 2.4
            fillColor: "transparent"
            capStyle: ShapePath.FlatCap
            Behavior on strokeColor { ColorAnimation { duration: Ap.ms(Ap.durFast) } }
            PathSvg { path: root.segments }
        }
    }
}
