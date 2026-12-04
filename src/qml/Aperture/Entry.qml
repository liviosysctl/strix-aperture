// One line on a plate, 20px high: a task with its tick box, a time with what happens then, a name
// with its value, a host with its meter.
//   Entry { checkable: true; text: "Answer the letter" }
//   Entry { code: "13:00"; text: "Class"; end: "until 16:30"; now: true }
//   Entry { code: "hv-01"; Meter { value: 0.17 } }
//   Entry { running: true; tone: "go"; text: "Building"; Lamps { count: 4; step: 2 } }
import QtQuick

Item {
    id: root

    /// Set in mono before the text: a time, a host name, a number
    property string code
    property string text
    /// At the right edge, smaller and muted; endCode sets it in mono. With endWidth it keeps that
    /// width, so what stands before it lines up from row to row.
    property string end
    property bool endCode: false
    property int endWidth: 0
    /// The current row of its plate
    property bool now: false
    /// The last line of a plate, summing up
    property bool quiet: false
    /// "go" for the line that says what runs right now
    property string tone
    /// The turning mark before the text
    property bool running: false
    /// A tick box before the text. A ticked task turns faint; an option does not.
    property bool checkable: false
    property bool checked: false
    property bool option: false
    /// What stands at the right end: a Meter, Lamps
    default property alias trailing: tail.data
    signal toggled(bool checked)

    readonly property bool small: quiet || tone === "go"

    width: parent ? parent.width : 0
    height: 20

    Row {
        id: lead
        height: parent.height
        spacing: Ap.space2
        Tick {
            visible: root.checkable
            anchors.verticalCenter: parent.verticalCenter
            checked: root.checked
            onToggled: checked => {
                root.checked = checked
                root.toggled(checked)
            }
        }
        Mark {
            visible: root.running
            anchors.verticalCenter: parent.verticalCenter
            tone: "go"
            running: root.running
        }
        Type {
            visible: root.code !== ""
            anchors.verticalCenter: parent.verticalCenter
            style: "code"
            text: root.code
            color: root.now ? Ap.accentText : Ap.textMuted
            font.weight: root.now ? Font.DemiBold : Font.Normal
        }
    }
    Type {
        x: lead.width > 0 ? lead.width + Ap.space2 : 0
        width: Math.max(0, parent.width - x - (tail.width > 0 ? tail.width + Ap.space2 : 0))
        height: parent.height
        style: root.small ? "caption" : root.now ? "label" : "body"
        text: root.text
        color: root.checkable && root.checked && !root.option ? Ap.textFaint : root.tone === "go" ? Ap.goText : root.quiet ? Ap.textMuted : Ap.text
        Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durBase) } }
    }
    Row {
        id: tail
        anchors { right: parent.right; verticalCenter: parent.verticalCenter }
        spacing: Ap.space2
        // The text stands at the very end, a meter or lamps before it
        layoutDirection: Qt.RightToLeft
        Type {
            visible: root.end !== ""
            anchors.verticalCenter: parent.verticalCenter
            width: Math.max(implicitWidth, root.endWidth)
            horizontalAlignment: Text.AlignRight
            style: root.endCode ? "code" : "caption"
            text: root.end
            color: Ap.textMuted
        }
        // A meter or lamps stand at the middle of the line
        onChildrenChanged: { for (const child of children) child.anchors.verticalCenter = verticalCenter }
    }
}
