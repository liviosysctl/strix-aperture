// Desktop 0 as a whole: the wall, and on it the greeting, the plates on their cells and, when a
// core asks something, one piece of smoked glass. arrive() plays the one large motion of the
// system: the lights flicker on, the panels turn to the room, the lens opens, the greeting writes
// itself, the plates resolve in turn, smoked glass slips in last. The bar stands in the first
// column of cells and is the host's: its pieces are Piece.
//   Desk { id: desk; Greeting { … } Plate { cellX: 1; cellY: 2; … } SmokedGlass { … } }
//
// Direct manipulation: the desk moves when you move. It knows where the pointer is (`pointer`),
// and everything on it follows that on the one spring (Lift). What you do sends a wave across it
// (`wave`): from where you pressed, from the plate that opens, from the key you used. Each
// thing it reaches starts when the wave arrives there (`delay`), so every motion on the desk runs
// out from one point at one speed.
import QtQuick

Item {
    id: root

    /// What stands on a desk finds it by this
    readonly property bool apDesk: true
    default property alias content: stage.data
    /// The plate that is open to the size of a window, or null: one at a time
    property Item openPlate: null

    /// Where the pointer is on the desk, and whether it is on it at all
    readonly property QtObject pointer: QtObject {
        property real x: -10000
        property real y: -10000
        property bool over: false
    }

    /// A wave runs out from x, y on the desk. kind: pulse (a press), turn (the panels show their
    /// back, a window opened), face (they turn to the room again), resolve (something arrives)
    signal wave(real x, real y, string kind)
    /// How long a wave from x, y takes to reach the middle of `item`
    function delay(x, y, item) {
        if (!item) return 0
        const c = item.mapToItem(root, item.width / 2, item.height / 2)
        return Math.hypot(c.x - x, c.y - y) / Ap.wave
    }
    /// A wave from the middle of `item`
    function waveFrom(item, kind) {
        if (!item) return
        const c = item.mapToItem(root, item.width / 2, item.height / 2)
        root.wave(c.x, c.y, kind)
    }

    /// Everything on the desk arrives in its turn
    signal arriving()
    function arrive() {
        wall.arrive()
        root.arriving()
    }

    /// A plate says it opened: the one that was open closes, and the room turns its back
    function opened(plate) {
        if (root.openPlate && root.openPlate !== plate) root.openPlate.open = false
        root.openPlate = plate
        root.waveFrom(plate, "turn")
    }
    function closed(plate) {
        if (root.openPlate !== plate) return
        root.openPlate = null
        root.waveFrom(plate, "face")
    }

    // A mouse reports far more often than the screen is drawn: what follows the pointer reads it
    // once a frame, so every movement costs one round of work per frame at most
    QtObject {
        id: raw
        property real x: -10000
        property real y: -10000
        property bool fresh: false
    }
    HoverHandler {
        onPointChanged: {
            raw.x = point.position.x
            raw.y = point.position.y
            raw.fresh = true
        }
        onHoveredChanged: root.pointer.over = hovered
    }
    FrameAnimation {
        running: raw.fresh
        onTriggered: {
            root.pointer.x = raw.x
            root.pointer.y = raw.y
            raw.fresh = false
        }
    }
    // Every press on the desk, also on a button or a plate, sends a pulse through the wall
    PointHandler {
        acceptedButtons: Qt.LeftButton
        onActiveChanged: if (active && !Ap.reducedMotion) root.wave(point.position.x, point.position.y, "pulse")
    }

    /// The cells of everything that is mounted on the wall: each stands on a panel of its own
    readonly property var claims: {
        // The bar: the first column, from the ceiling to the floor
        const all = [[0, 0, 1, wall.rows]]
        for (const item of stage.children) {
            const c = item.claim
            if (c && c.width > 0 && c.height > 0) all.push([c.x, c.y, c.width, c.height])
        }
        return all
    }

    Wall { id: wall; anchors.fill: parent; claims: root.claims; desk: root }
    Item {
        id: stage
        anchors.fill: parent

        // Behind a window that leaves part of the desk in view the room dims; a click there closes it
        Rectangle {
            anchors.fill: parent
            z: 4
            visible: opacity > 0
            color: Ap.smoke
            opacity: root.openPlate && root.openPlate.partial ? Ap.dimLights : 0
            Behavior on opacity { NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
            TapHandler { onTapped: if (root.openPlate) root.openPlate.open = false }
        }
    }
}
