// A clear plate in front of the wall, a whole number of cells wide and high, held by a pin in
// each corner. Its head is one line: a running number, the title, and at the right its state.
// Under it stand rows (Entry), at most one Rule and a last line.
//   Plate { cellX: 1; cellY: 2; cellW: 3; cellH: 3; index: "01"; title: "To-dos"; status: "4 open"
//       Entry { checkable: true; text: "Answer the letter" } }
//   Plate { cellX: 4; cellY: 4; cellW: 1; cellH: 1; Numeral { value: "17%"; unit: "CPU" } }
//
// A plate with more to show than fits its cells gets a larger view as `more`. It then carries the
// expand button and opens to the size of a window: every cell beside the bar, a solid sheet on
// its four pins with the hair line of the focused window. Its head grows with it: the running
// number as the numeral of a sign, the title large, and under it `note`, one line on what the
// window shows.
//   Plate { …; note: "Eight instances in seven networks"; more: Item { … } }
// A window that has less to show takes fewer cells, in the middle of the desk, and the room
// behind it dims:
//   Plate { …; windowW: 12; windowH: 7; more: Item { … } }
//
// A plate with an `origin` is the window of something else, such as smoked glass: it is hidden
// until it is opened, grows from the place of its origin and shrinks back to it.
//
// It moves with you: under the pointer it lifts off the wall, leans towards it and catches its
// light. It resolves from dots when the desk arrives. Opened, it turns over like a page and
// unfolds to the window while the room behind it turns its back; the other plates sink back.
import QtQuick
import QtQuick.Effects

Item {
    id: root

    property int cellX: 0
    property int cellY: 0
    property int cellW: 3
    property int cellH: 2
    property string index
    property string title
    /// The state at the right of the head, in a word or two
    property string status
    /// One line under the title of the window
    property string note
    /// The mark before the state: accent, success, go, warning or error; none without
    property string tone
    property bool running: false
    /// Its place among the plates that arrive: later ones rise later
    property int turn: 0
    default property alias content: body.data
    /// The larger view, shown while the plate is open
    property alias more: details.data
    property bool open: false
    /// The cells the window takes, in the middle of the desk; 0 is every cell beside the bar
    property int windowW: 0
    property int windowH: 0
    /// What this plate is the window of
    property Item origin: null
    /// The cells it takes on the wall, which puts one panel under them; a window takes none
    readonly property rect claim: origin ? Qt.rect(0, 0, 0, 0) : Qt.rect(cellX, cellY, cellW, cellH)

    readonly property Item desk: Ap.deskOf(root)
    readonly property bool one: cellW === 1 && cellH === 1
    /// Without a head: a plate of one cell, and one with neither a number nor a title, such as the field of the assistant
    readonly property bool bare: one || (index === "" && title === "")
    readonly property bool expandable: details.children.length > 0
    /// Between its cells and the window: 0 at rest, 1 open
    property real spread: 0
    /// Turning over as it opens or closes: the face shrinks to its edge and grows back
    property real fold: 1
    /// Another plate is open: this one sinks back
    property real sunk: 0
    /// Risen onto the wall: 0 before it arrives, 1 standing
    property real shown: 1

    // Where it stands at rest, and as a window
    readonly property rect rest: origin ? Qt.rect(origin.x, origin.y, origin.width, origin.height)
                                        : Qt.rect(cellX * Ap.cell + Ap.plateGap, cellY * Ap.cell + Ap.plateGap, cellW * Ap.cell - 2 * Ap.plateGap, cellH * Ap.cell - 2 * Ap.plateGap)
    readonly property rect wide: {
        if (!desk) return rest
        const all = Qt.rect(Ap.cell + Ap.plateGap, Ap.plateGap, desk.width - Ap.cell - 2 * Ap.plateGap, desk.height - 2 * Ap.plateGap)
        const columns = Math.floor(desk.width / Ap.cell) - 1
        const rows = Math.floor(desk.height / Ap.cell)
        if (windowW <= 0 || windowH <= 0 || windowW >= columns || windowH >= rows) return all
        // On whole cells, a little above the middle
        const left = 1 + Math.floor((columns - windowW) / 2)
        const top = Math.max(0, Math.floor((rows - windowH) / 2) - 1)
        return Qt.rect(left * Ap.cell + Ap.plateGap, top * Ap.cell + Ap.plateGap, windowW * Ap.cell - 2 * Ap.plateGap, windowH * Ap.cell - 2 * Ap.plateGap)
    }
    /// The window leaves part of the desk in view
    readonly property bool partial: desk !== null && (wide.width < desk.width - 2 * Ap.cell || wide.height < desk.height - Ap.cell)
    property real restX: rest.x
    property real restY: rest.y
    property real restW: rest.width
    property real restH: rest.height
    // A plate that takes other cells travels there
    Behavior on restX { enabled: !root.origin; NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
    Behavior on restY { enabled: !root.origin; NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
    Behavior on restW { enabled: !root.origin; NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
    Behavior on restH { enabled: !root.origin; NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }

    x: restX + (wide.x - restX) * spread
    y: restY + (wide.y - restY) * spread
    width: restW + (wide.width - restW) * spread
    height: restH + (wide.height - restH) * spread
    z: spread > 0 || fold < 1 && open ? 5 : 0
    visible: !origin || spread > 0
    opacity: shown * (1 - 0.35 * sunk)
    scale: 1 - 0.04 * sunk + 0.015 * called
    transform: [
        Scale { origin.x: root.width / 2; xScale: Math.max(0.02, root.fold) },
        Translate { x: lift.dx; y: lift.dy + 14 * (1 - root.shown) - 1.6 * Ap.lift * root.called }
    ]

    /// Named by a key: it rises toward you for a moment, as under the pointer, and lets a pulse run
    /// through the wall from where it stands
    property real called: 0
    function nudge() {
        if (desk) desk.waveFrom(root, "pulse")
        if (!Ap.reducedMotion) nudging.restart()
    }
    SequentialAnimation {
        id: nudging
        NumberAnimation { target: root; property: "called"; to: 1; duration: Ap.durFast; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
        PauseAnimation { duration: Ap.durMove }
        NumberAnimation { target: root; property: "called"; to: 0; duration: Ap.durSlow; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
    }
    layer.enabled: dots.running
    layer.effect: dots.effect

    Lift { id: lift; kind: "lift"; active: !root.open && root.spread === 0 && root.shown === 1 && !root.origin }
    Dots { id: dots }

    onOpenChanged: {
        if (Ap.reducedMotion) {
            spread = open ? 1 : 0
        } else if (open) {
            closing.stop()
            opening.restart()
        } else {
            opening.stop()
            closing.restart()
        }
        if (!desk) return
        if (open) desk.opened(root)
        else desk.closed(root)
    }
    // Opening: the plate turns to its edge where it stands, then unfolds as the window while it grows
    SequentialAnimation {
        id: opening
        NumberAnimation { target: root; property: "fold"; to: 0; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
        ParallelAnimation {
            NumberAnimation { target: root; property: "fold"; to: 1; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
            NumberAnimation { target: root; property: "spread"; to: 1; duration: Ap.durMove; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
        }
    }
    // Closing: the window shrinks back to its cells, turns to its edge there and shows its face again
    SequentialAnimation {
        id: closing
        NumberAnimation { target: root; property: "spread"; to: 0; duration: Ap.durMove; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
        NumberAnimation { target: root; property: "fold"; to: 0; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
        NumberAnimation { target: root; property: "fold"; to: 1; duration: Ap.durFlip / 2; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
    }

    // Arriving: once the panels behind it have turned to the room, it rises and resolves from dots
    SequentialAnimation {
        id: rising
        PropertyAction { target: root; property: "shown"; value: 0 }
        PauseAnimation { id: risingWait; duration: 0 }
        ScriptAction { script: dots.resolve(0, root.height / 2) }
        NumberAnimation { target: root; property: "shown"; to: 1; duration: Ap.durSlow; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
    }
    // Sinking back while another plate is open, rising again when it closes; each when the wave arrives
    SequentialAnimation {
        id: sinking
        property real to: 0
        PauseAnimation { id: sinkingWait; duration: 0 }
        NumberAnimation { target: root; property: "sunk"; to: sinking.to; duration: Ap.durMove; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
    }
    Connections {
        target: root.desk
        function onArriving() {
            if (root.origin || Ap.reducedMotion) return
            // As the panels: after the first lights, from the bar, and one turn of a panel later
            risingWait.duration = 320 + Ap.durFlip + root.desk.delay(0, root.desk.height / 2, root) + root.turn * Ap.stagger
            rising.restart()
        }
        function onWave(x, y, kind) {
            if (kind !== "turn" && kind !== "face") return
            if (root.open || root.origin) return
            sinkingWait.duration = Ap.ms(root.desk.delay(x, y, root))
            sinking.to = kind === "turn" ? 1 : 0
            sinking.restart()
        }
    }

    Shadow {
        kind: "plate"
        raise: Math.max(lift.rise, root.called)
        // The layer of the dots would cut it off: it comes once the plate stands
        opacity: dots.running ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: Ap.ms(Ap.durBase) } }
    }
    Rectangle {
        id: glass
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Qt.rgba(Ap.surface.r + (1 - Ap.surface.r) * (1 - root.spread), Ap.surface.g + (1 - Ap.surface.g) * (1 - root.spread), Ap.surface.b + (1 - Ap.surface.b) * (1 - root.spread),
                       Ap.plateGlass + (1 - Ap.plateGlass) * root.spread)
        border.width: Ap.lineHair
        border.color: root.open || root.called > 0.5 ? Ap.borderActive : Ap.wallEdge
        Behavior on border.color { ColorAnimation { duration: Ap.ms(Ap.durMove) } }
    }
    // The sheet of a window: lighter at its head, where the title stands
    Rectangle {
        anchors { fill: parent; margins: 1 }
        radius: Ap.radiusLg - 1
        opacity: root.spread
        visible: opacity > 0
        gradient: Gradient {
            GradientStop { position: 0; color: Ap.surfaceRaised }
            GradientStop { position: Math.min(0.5, 2 * banner.height / Math.max(1, root.height)); color: Ap.alpha(Ap.surfaceRaised, 0) }
        }
    }
    // A little more light on its upper half, as on glass that stands upright
    Rectangle {
        anchors { fill: parent; margins: 1 }
        radius: Ap.radiusLg - 1
        opacity: 1 - root.spread
        gradient: Gradient {
            GradientStop { position: 0; color: Ap.alpha(Ap.wallEdge, 0.5) }
            GradientStop { position: 1; color: Ap.alpha(Ap.wallEdge, 0) }
        }
    }
    // The light of the pointer on the lifted glass: a soft band that follows it across
    Item {
        anchors { fill: parent; margins: Ap.radiusLg / 2 }
        clip: true
        visible: lift.rise > 0.01
        opacity: 0.7 * lift.rise
        Rectangle {
            width: parent.width * 0.6
            height: parent.height * 2
            y: -parent.height / 2
            x: (lift.desk ? root.mapFromItem(lift.desk, lift.pointer.x, 0).x : 0) - width / 2 - parent.x
            rotation: 18
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Ap.alpha(Ap.wallEdge, 0) }
                GradientStop { position: 0.5; color: Ap.alpha(Ap.wallEdge, 0.6) }
                GradientStop { position: 1; color: Ap.alpha(Ap.wallEdge, 0) }
            }
        }
    }
    // The pins: 9px in from both edges; a plate of one cell has none
    Repeater {
        model: root.one ? 0 : 4
        Rectangle {
            required property int index
            x: (index % 2 ? root.width - 9 : 9) - width / 2
            y: (index < 2 ? 9 : root.height - 9) - height / 2
            z: 1
            width: Ap.standoffSize
            height: Ap.standoffSize
            radius: width / 2
            color: Ap.standoffRing
            Rectangle { anchors.centerIn: parent; width: 3.2; height: 3.2; radius: 1.6; color: Ap.standoff }
        }
    }

    Item {
        id: head
        visible: !root.bare && opacity > 0
        opacity: Math.max(0, 1 - 2 * root.spread)
        x: Ap.space4
        y: Ap.space2
        width: parent.width - 2 * Ap.space4
        height: 18

        Type {
            id: number
            visible: root.index !== ""
            height: parent.height
            style: "code"
            text: root.index
            color: Ap.textFaint
        }
        Type {
            x: number.visible ? number.width + Ap.space2 : 0
            width: Math.max(0, parent.width - x - tools.width - Ap.space2)
            height: parent.height
            style: "heading"
            text: root.title
        }
        Row {
            id: tools
            anchors { right: parent.right; verticalCenter: parent.verticalCenter }
            spacing: 5
            Mark { visible: root.tone !== "" || root.running; anchors.verticalCenter: parent.verticalCenter; tone: root.tone; running: root.running }
            Type { visible: root.status !== ""; anchors.verticalCenter: parent.verticalCenter; style: "caption"; text: root.status; color: root.tone === "go" ? Ap.goText : Ap.textMuted }
            Item { visible: expander.visible; width: Ap.space1; height: 1 }
            Expand { id: expander; visible: root.expandable; anchors.verticalCenter: parent.verticalCenter; open: root.open; onClicked: root.open = !root.open }
        }
    }
    // The head of the window: it comes with the larger view and goes with it
    Item {
        id: banner
        x: Ap.space5
        y: Ap.space4
        width: parent.width - 2 * Ap.space5
        height: 56
        visible: opacity > 0
        opacity: details.opacity

        Type {
            id: numeral
            visible: root.index !== ""
            anchors.verticalCenter: parent.verticalCenter
            style: "figure"
            text: root.index
        }
        Column {
            x: numeral.visible ? numeral.width + Ap.space4 : 0
            anchors.verticalCenter: parent.verticalCenter
            Type { style: "banner"; text: root.title }
            Type { visible: root.note !== ""; style: "body"; lineHeight: 18; text: root.note; color: Ap.textMuted }
        }
        Row {
            anchors { right: parent.right; verticalCenter: parent.verticalCenter }
            spacing: Ap.space2
            Mark { visible: root.tone !== "" || root.running; anchors.verticalCenter: parent.verticalCenter; tone: root.tone; running: root.running }
            Type { visible: root.status !== ""; anchors.verticalCenter: parent.verticalCenter; style: "body"; text: root.status; color: root.tone === "go" ? Ap.goText : Ap.textMuted }
            Item { width: Ap.space2; height: 1 }
            Expand { anchors.verticalCenter: parent.verticalCenter; large: true; open: true; onClicked: root.open = false }
        }
        Rectangle { y: parent.height + Ap.space3; width: parent.width; height: Ap.lineHair; color: Ap.border }
    }

    // What stands on the plate at rest: it goes at once when the plate opens and comes back when it stands again
    Column {
        id: body
        x: root.one ? Ap.space2 : root.bare ? Ap.space5 : Ap.space4
        // A plate without a head centres what stands on it between its pins
        y: root.one ? Ap.space2 : root.bare ? (root.restH - height) / 2 : Ap.space2 + head.height + Ap.space2
        width: root.restW - x - (root.one ? Ap.space1 : root.bare ? Ap.space5 : Ap.space4)
        visible: root.spread === 0 && !root.origin
        opacity: visible ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: Ap.ms(Ap.durBase) } }
    }
    // The larger view, laid out once at the size of the window and zoomed with the sheet: it comes
    // closer as the plate opens and draws back into it as it closes, in view for the larger half
    Item {
        id: details
        readonly property real zoom: Math.min(1, root.width / Math.max(1, root.wide.width), root.height / Math.max(1, root.wide.height))
        x: Ap.space5 * zoom
        y: (banner.y + banner.height + Ap.space3 + Ap.space5) * zoom
        width: root.wide.width - 2 * Ap.space5
        height: root.wide.height - (banner.y + banner.height + Ap.space3 + Ap.space5) - Ap.space5
        transform: Scale { xScale: details.zoom; yScale: details.zoom }
        visible: opacity > 0
        opacity: Math.max(0, Math.min(1, (root.spread - 0.3) / 0.5))
    }
}
