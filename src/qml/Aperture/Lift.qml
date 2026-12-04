// Motion that follows the pointer, for one thing on a desk. It reads where the pointer is
// (Desk.pointer) and gives the offset its thing takes, on the one spring of the system:
//   Lift { id: lift; kind: "lift" }    transform: Translate { x: lift.dx; y: lift.dy }
//
// lift: a plate or a sign rises off the wall while the pointer is on it (rise, 0 to 1, for its
// shadow and its light) and leans a little towards it. lean: a piece, a button, a lens leans
// towards the pointer within reach. give: a small thing moves out of its way and springs back.
// It takes its parent unless `target` says otherwise, and does nothing with reduced motion.
import QtQuick

Item {
    id: root

    /// lift, lean or give
    property string kind: "lean"
    property Item target: parent
    property bool active: true

    readonly property Item desk: Ap.deskOf(target)
    readonly property QtObject pointer: desk ? desk.pointer : null
    readonly property bool on: active && !Ap.reducedMotion && pointer !== null && pointer.over && target !== null && target.visible

    /// How near the pointer is, 0 to 1: 1 on the thing, falling off to 0 at the edge of reach.
    /// A plate takes a quarter of the reach, so only the one under the pointer lifts; a small thing
    /// that gives way takes a fifth, so only those beside the pointer part, and a row stays a row.
    readonly property real near: {
        if (!on) return 0
        const px = pointer.x, py = pointer.y
        const p = target.mapToItem(desk, 0, 0)
        const dx = Math.max(p.x - px, 0, px - p.x - target.width)
        const dy = Math.max(p.y - py, 0, py - p.y - target.height)
        const falloff = kind === "lift" ? Ap.reach / 4 : kind === "give" ? Ap.reach / 5 : Ap.reach
        return Math.max(0, 1 - Math.hypot(dx, dy) / falloff)
    }
    /// From the middle of the thing towards the pointer, as a unit vector
    readonly property point toward: {
        if (!on) return Qt.point(0, 0)
        const c = target.mapToItem(desk, target.width / 2, target.height / 2)
        const vx = pointer.x - c.x, vy = pointer.y - c.y
        const d = Math.max(1, Math.hypot(vx, vy))
        return Qt.point(vx / d, vy / d)
    }

    /// How far the thing has risen, 0 to 1: lift only
    property real rise: kind === "lift" ? near * near : 0
    /// The offset to apply
    property real dx: kind === "give" ? -toward.x * Ap.give * Math.pow(near, 1.5) : toward.x * Ap.lean * near
    property real dy: kind === "give" ? -toward.y * Ap.give * Math.pow(near, 1.5) : toward.y * Ap.lean * near - Ap.lift * rise

    Behavior on rise { enabled: !Ap.reducedMotion; SpringAnimation { spring: Ap.spring; damping: Ap.damping; epsilon: 0.005 } }
    Behavior on dx { enabled: !Ap.reducedMotion; SpringAnimation { spring: Ap.spring; damping: Ap.damping; epsilon: 0.05 } }
    Behavior on dy { enabled: !Ap.reducedMotion; SpringAnimation { spring: Ap.spring; damping: Ap.damping; epsilon: 0.05 } }

    width: 0
    height: 0
    visible: false
}
