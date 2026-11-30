// The one number of a plate of one cell, with its unit under it:
//   Plate { cellW: 1; cellH: 1; Numeral { value: "17%"; unit: "CPU" } }
import QtQuick

Column {
    id: root

    property string value
    property string unit

    Type { style: "numeral"; text: root.value }
    Type { style: "caption"; text: root.unit; color: Ap.textMuted }
}
