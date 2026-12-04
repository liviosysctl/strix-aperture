// The key that was just pressed, for a moment on the desk: its caps go down one after the other as
// a wave runs from the first, and the words say what it did. It is made of the parts everything on
// the desk moves with: it resolves from dots at the first cap (Dots), sends a pulse through the
// wall from there (Desk.wave), turns its words over when another key follows (Flip), leans
// toward the pointer (Lift), and goes the way smoked glass goes, folding into a line of light.
//   Chord { id: chord }      chord.show("Super Alt 3", "Open a plate")
import QtQuick

Item {
    id: root

    /// The keys, as the cheat sheet writes them
    property string keys
    property string text
    /// The key does nothing here: its words are quieter
    property bool idle: false
    /// How long it stands after the last press
    property int stay: 2200
    readonly property Item desk: Ap.deskOf(root)
    readonly property var caps: keys.split(" ").filter(w => w !== "")

    /// 0 gone, 1 standing
    property real shown: 0
    /// Folding into the crack: 0 standing, 1 a line of light
    property real rift: 0
    /// Every press: the caps go down in turn
    signal struck()

    width: row.width + 2 * Ap.space4
    height: Ap.control + 2 * Ap.space3
    // Another key with longer words: the plate grows to them while they turn over
    Behavior on width {
        enabled: root.shown === 1 && !leaving.running
        NumberAnimation { duration: Ap.ms(Ap.durFlip); easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
    }
    z: 8
    visible: shown > 0
    opacity: Math.min(1, shown * 3)
    transform: [
        Scale { origin.x: root.width / 2; xScale: 1 - 0.985 * root.rift },
        Translate { x: lean.dx; y: lean.dy + 10 * (1 - root.shown) }
    ]
    layer.enabled: dots.running
    layer.effect: dots.effect

    function show(keys, text, idle) {
        const fresh = shown === 0 || leaving.running
        leaving.stop()
        rift = 0
        root.keys = keys
        root.text = text
        root.idle = !!idle
        if (Ap.reducedMotion) {
            shown = 1
        } else {
            if (fresh) {
                shown = 0
                rising.restart()
                dots.resolve(Ap.space4, height / 2)
            }
            root.struck()
            if (desk) {
                const at = root.mapToItem(desk, Ap.space4, height / 2)
                desk.wave(at.x, at.y, "pulse")
            }
        }
        hold.restart()
    }
    function leave() {
        hold.stop()
        if (shown === 0) return
        if (Ap.reducedMotion) shown = 0
        else if (!leaving.running) leaving.restart()
    }

    Lift { id: lean; kind: "lean" }
    Dots { id: dots }
    Timer { id: hold; interval: root.stay; onTriggered: root.leave() }

    NumberAnimation {
        id: rising
        target: root
        property: "shown"
        to: 1
        duration: Ap.ms(Ap.durMove)
        easing.type: Easing.BezierSpline
        easing.bezierCurve: Ap.easeSpring
    }
    SequentialAnimation {
        id: leaving
        NumberAnimation { target: root; property: "rift"; to: 1; duration: Ap.durRift; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeIn }
        NumberAnimation { target: root; property: "shown"; to: 0; duration: Ap.durFast }
        PropertyAction { target: root; property: "rift"; value: 0 }
    }

    Shadow { kind: "plate"; opacity: (dots.running ? 0 : 1) * (1 - root.rift) }
    // A clear plate, as those on the wall
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Ap.alpha(Ap.surface, Ap.plateGlass)
        border.width: Ap.lineHair
        border.color: Ap.wallEdge
    }
    Rectangle {
        anchors { fill: parent; margins: 1 }
        radius: Ap.radiusLg - 1
        gradient: Gradient {
            GradientStop { position: 0; color: Ap.alpha(Ap.wallEdge, 0.5) }
            GradientStop { position: 1; color: Ap.alpha(Ap.wallEdge, 0) }
        }
    }

    Row {
        id: row
        x: Ap.space4
        anchors.verticalCenter: parent.verticalCenter
        spacing: Ap.space2

        Repeater {
            model: root.caps
            // A key cap: its face goes down onto its edge when the wave of the press reaches it
            Item {
                id: cap
                required property string modelData
                required property int index
                property real down: 0
                width: Math.max(height, word.implicitWidth + 2 * Ap.space2)
                height: Ap.control - 6
                anchors.verticalCenter: parent.verticalCenter

                Rectangle {
                    anchors { fill: parent; topMargin: 3 }
                    radius: Ap.radiusSm
                    color: Ap.borderStrong
                }
                Rectangle {
                    width: parent.width
                    height: parent.height - 3
                    y: 3 * cap.down
                    radius: Ap.radiusSm
                    color: cap.down > 0.5 ? Ap.surfaceSunken : Ap.surfaceRaised
                    border.width: Ap.lineHair
                    border.color: Ap.borderStrong
                    Type {
                        id: word
                        anchors.centerIn: parent
                        style: "code"
                        text: cap.modelData
                        color: root.idle ? Ap.textMuted : Ap.text
                    }
                }

                SequentialAnimation {
                    id: stroke
                    PauseAnimation { duration: cap.index * Ap.staggerPlate }
                    NumberAnimation { target: cap; property: "down"; to: 1; duration: Ap.durInstant; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeOut }
                    // The last key stays down while the others are held
                    PauseAnimation { duration: (root.caps.length - 1 - cap.index) * Ap.staggerPlate + Ap.durFast }
                    NumberAnimation { target: cap; property: "down"; to: 0; duration: Ap.durSlow; easing.type: Easing.BezierSpline; easing.bezierCurve: Ap.easeSpring }
                }
                Connections {
                    target: root
                    function onStruck() { stroke.restart() }
                }
            }
        }
        Item { width: Ap.space2; height: 1 }
        Flip {
            anchors.verticalCenter: parent.verticalCenter
            style: "label"
            text: root.text
            color: root.idle ? Ap.textMuted : Ap.text
        }
    }

    // The line of light it folds into
    Rectangle {
        anchors.fill: parent
        radius: Ap.radiusLg
        color: Ap.wallEdge
        opacity: Math.min(1, root.rift * 1.6)
        visible: opacity > 0.01
    }
}
