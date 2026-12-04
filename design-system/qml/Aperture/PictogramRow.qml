// The row of pictograms at the foot of a sign: every name of `names` in its place, lit, near or
// off. `lit` and `near` list the names in that state.
//   PictogramRow { names: ["management", "clients", "development"]; lit: ["development"]; near: ["management"] }
import QtQuick

Row {
    id: root

    property var names: []
    property var lit: []
    property var near: []
    property int size: Ap.pictogram

    spacing: Math.max(3, Math.round(size * 0.17))

    Repeater {
        model: root.names
        Pictogram {
            required property string modelData
            name: modelData
            size: root.size
            lamp: root.lit.indexOf(modelData) >= 0 ? "lit" : root.near.indexOf(modelData) >= 0 ? "near" : "off"
        }
    }
}
