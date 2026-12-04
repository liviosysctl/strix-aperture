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
import QtQuick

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
    property real spread: open ? 1 : 0
    Behavior on spread { NumberAnimation { duration: Ap.ms(Ap.durMove); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut } }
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
    z: spread > 0 ? 5 : 0
    visible: !origin || spread > 0
    opacity: shown
    transform: Translate { y: 14 * (1 - root.shown) }

    onOpenChanged: {
        if (!desk) return
        if (open) desk.opened(root)
        else desk.closed(root)
    }

    SequentialAnimation {
        id: rising
        PropertyAction { target: root; property: "shown"; value: 0 }
        PauseAnimation { duration: 1250 + root.turn * Ap.staggerPlate }
        NumberAnimation { target: root; property: "shown"; to: 1; duration: Ap.durSlow; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
    }
    Connections {
        target: root.desk
        function onArriving() { if (!root.origin && !Ap.reducedMotion) rising.restart() }
    }

    Shadow { kind: "plate" }
    Rectangle {
        id: glass
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Qt.rgba(Ap.surface.r + (1 - Ap.surface.r) * (1 - root.spread), Ap.surface.g + (1 - Ap.surface.g) * (1 - root.spread), Ap.surface.b + (1 - Ap.surface.b) * (1 - root.spread),
                       Ap.plateGlass + (1 - Ap.plateGlass) * root.spread)
        border.width: Ap.lineHair
        border.color: root.open ? Ap.borderActive : Ap.wallEdge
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
    // The larger view: it fades in from the halfway point and goes as the plate begins to close
    Item {
        id: details
        x: Ap.space5
        y: banner.y + banner.height + Ap.space3 + Ap.space5
        width: root.width - 2 * Ap.space5
        height: root.height - y - Ap.space5
        visible: opacity > 0
        opacity: root.open ? Math.max(0, root.spread * 2 - 1) : 0
        Behavior on opacity { enabled: !root.open; NumberAnimation { duration: Ap.ms(Ap.durFast) } }
    }
}
