// Text in one of the type styles of the system, with its size, line, weight and the width of the
// typeface:
//   Type { style: "heading"; text: "To-dos" }
import QtQuick

Text {
    id: root

    /// greeting, voice, numeral, heading, body, label, caption, code, clock, figure or banner
    property string style: "body"
    readonly property var face: Ap.type[style] || Ap.type.body

    color: Ap.text
    font.family: face.family
    font.pixelSize: face.size
    font.weight: face.weight
    font.variableAxes: face.width === 100 ? ({}) : ({ "wdth": face.width })
    // Figures stand in columns
    font.features: ({ "tnum": 1 })
    lineHeight: face.line
    lineHeightMode: Text.FixedHeight
    verticalAlignment: Text.AlignVCenter
    elide: Text.ElideRight
    textFormat: Text.PlainText
}
