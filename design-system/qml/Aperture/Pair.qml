// A label with its value, parted by two colons:
//   Pair { label: "Target"; value: "git-01"; code: true }
import QtQuick

Row {
    id: root

    property string label
    property string value
    /// The value is set in mono: a name, a path, a number
    property bool code: false
    /// On smoked glass the colons take its muted colour
    property bool onGlass: false

    height: 20
    spacing: Ap.space2

    Type { height: parent.height; style: "label"; text: root.label; color: root.onGlass ? Ap.inkOnSmoke : Ap.text }
    Type { height: parent.height; text: "::"; color: root.onGlass ? Ap.inkOnSmokeMuted : Ap.textFaint }
    Type { height: parent.height; style: root.code ? "code" : "body"; text: root.value; color: root.onGlass ? Ap.inkOnSmoke : Ap.text }
}
