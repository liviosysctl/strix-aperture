// The one dark plate: what a core slips in when it asks, announces or answers. It stands further
// out than a clear plate and may cover one. At most one on a desk at a time.
//   SmokedGlass { who: "GLaDOS asks for approval"; title: "Deploy to git-01"; code: "server-base, 3 commits"; asks: true
//       Pill { text: "Deny"; onGlass: true; onClicked: deny() } Pill { text: "Approve"; go: true; onClicked: approve() } }
//   SmokedGlass { who: "GLaDOS"; speaking: true; voice: "The build is at step 2 of 4." }
// A question with details names the plate that holds them as `opens`: the glass then carries the
// expand button, goes while that window is open and stands there again when it closes.
//
// It slips in from the edge and resolves from dots as it comes. When it goes, it folds into a
// crack of light where the pointer last was and the crack closes (leave()).
import QtQuick

Item {
    id: root

    /// Who speaks and why, in one short line
    property string who
    property string title
    /// At most one line in mono under the title
    property string code
    /// What the core says in a sentence, in place of a title
    property string voice
    /// It asks something of the person: the orange bar at its left breathes while it waits
    property bool asks: false
    /// The core speaks aloud: its wave stands after its name
    property bool speaking: false
    /// The plate that opens with the details (its origin is this glass)
    property Item opens: null
    default property alias actions: buttons.data

    readonly property Item desk: Ap.deskOf(root)
    /// Slipped in: 0 outside, 1 standing
    property real shown: 1

    // At the upper right of the desk, unless told otherwise
    x: desk ? desk.width - width - Ap.space3 : 0
    y: Ap.space3
    z: 4
    width: 3 * Ap.cell - 2 * Ap.plateGap
    height: column.height + 2 * Ap.space3
    visible: !opens || opens.spread === 0
    opacity: Math.min(1, shown * 2)
    transform: [
        Scale { origin.x: root.crackX; xScale: 1 - 0.985 * root.rift },
        Translate { x: lean.dx + 44 * (1 - root.shown); y: lean.dy }
    ]
    layer.enabled: dots.running
    layer.effect: dots.effect

    Lift { id: lean; kind: "lean" }
    Dots { id: dots }
    /// Folding into a crack: 0 standing, 1 a line of light
    property real rift: 0
    /// Where the crack opens: under the pointer if it is on the glass, else its middle
    property real crackX: width / 2

    /// Slides back out; gone() follows when it has left
    function leave() {
        if (Ap.reducedMotion) {
            root.shown = 0
            root.gone()
            return
        }
        const p = lean.pointer
        const at = p ? root.mapFromItem(lean.desk, p.x, p.y) : Qt.point(-1, -1)
        root.crackX = at.x >= 0 && at.x <= width ? at.x : width / 2
        leaving.restart()
    }
    signal gone()
    /// Slips in now, as it does when the desk arrives: for glass that comes with news
    function come() {
        slipping.stop()
        leaving.stop()
        if (Ap.reducedMotion) {
            rift = 0
            shown = 1
        } else {
            coming.restart()
        }
    }

    SequentialAnimation {
        id: slipping
        PropertyAction { target: root; property: "shown"; value: 0 }
        PauseAnimation { duration: 2700 }
        ScriptAction { script: dots.resolve(root.width, 0) }
        NumberAnimation { target: root; property: "shown"; to: 1; duration: 500; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
    }
    SequentialAnimation {
        id: coming
        PropertyAction { target: root; property: "rift"; value: 0 }
        PropertyAction { target: root; property: "shown"; value: 0 }
        ScriptAction { script: dots.resolve(root.width, 0) }
        NumberAnimation { target: root; property: "shown"; to: 1; duration: 500; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
    }
    SequentialAnimation {
        id: leaving
        NumberAnimation { target: root; property: "rift"; to: 1; duration: Ap.durRift; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
        NumberAnimation { target: root; property: "shown"; to: 0; duration: Ap.durFast }
        PropertyAction { target: root; property: "rift"; value: 0 }
        ScriptAction { script: root.gone() }
    }
    Connections {
        target: root.desk
        function onArriving() { if (!Ap.reducedMotion) slipping.restart() }
    }

    Shadow { kind: "smoke"; opacity: (dots.running ? 0 : 1) * (1 - root.rift) }
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusLg
        border.width: Ap.lineHair
        border.color: Ap.smokeLine
        gradient: Gradient {
            GradientStop { position: 0; color: Ap.alpha(Ap.smokeTop, Ap.smokeGlass) }
            GradientStop { position: 1; color: Ap.alpha(Ap.smoke, Ap.smokeGlass) }
        }
    }
    // A hair of light on its upper edge
    Rectangle { x: Ap.radiusLg; y: 1; width: parent.width - 2 * Ap.radiusLg; height: 1; color: Ap.alpha(Ap.wallEdge, 0.14) }
    Rectangle {
        visible: root.asks
        x: 7
        y: Ap.space3
        width: 3
        height: parent.height - 2 * Ap.space3
        radius: width / 2
        color: Ap.go
        SequentialAnimation on opacity {
            running: root.asks && root.visible && !Ap.reducedMotion && !Ap.resting
            loops: Animation.Infinite
            alwaysRunToEnd: true
            NumberAnimation { to: 0.55; duration: Ap.durLoop; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
            NumberAnimation { to: 1; duration: Ap.durLoop; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeInOut }
        }
    }

    Column {
        id: column
        x: root.asks ? 18 : Ap.space3
        y: Ap.space3
        width: parent.width - x - Ap.space3

        Item {
            width: parent.width
            height: 14
            Row {
                height: parent.height
                spacing: Ap.space2
                Type { anchors.verticalCenter: parent.verticalCenter; width: Math.min(implicitWidth, column.width - (expander.visible ? Ap.space5 : 0) - (wave.visible ? wave.width + Ap.space2 : 0)); style: "caption"; text: root.who; color: Ap.inkOnSmokeMuted }
                Wave { id: wave; visible: root.speaking; anchors.verticalCenter: parent.verticalCenter; on: root.speaking; onGlass: true }
            }
            Expand {
                id: expander
                visible: root.opens !== null
                anchors { right: parent.right; verticalCenter: parent.verticalCenter }
                onGlass: true
                onClicked: root.opens.open = true
            }
        }
        Type { visible: root.title !== ""; width: parent.width; topPadding: 2; style: "heading"; text: root.title; color: Ap.inkOnSmoke }
        Type { visible: root.code !== ""; width: parent.width; style: "code"; text: root.code; color: Ap.inkOnSmokeMuted }
        Type { visible: root.voice !== ""; width: parent.width; topPadding: Ap.space2; style: "voice"; text: root.voice; color: Ap.inkOnSmoke; wrapMode: Text.WordWrap; elide: Text.ElideNone }
        Row {
            id: buttons
            visible: children.length > 0
            topPadding: Ap.space3
            spacing: Ap.space3
        }
    }

    // The crack of light it folds into
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Ap.wallEdge
        opacity: Math.min(1, root.rift * 1.6)
        visible: opacity > 0.01
    }
}
