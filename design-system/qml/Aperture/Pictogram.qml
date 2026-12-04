// A pictogram on its tile, as on the signs of the facility. Three states, told apart by form and
// not by colour: lit (a dark tile) where the thing applies, near (a pale tile) where it is
// within reach, off (the drawing alone, faint) where it is neither. The same tiles stand in the
// same order on every sign of a wall, so their columns line up.
//   Pictogram { name: "development"; lamp: "lit" }
// Pictograms.paths lists the names. On a desk it moves out of the way of the pointer and
// springs back (Lift, give), as the flowers of a field do; `still` keeps it where it is.
import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property string name
    /// lit, near or off
    property string lamp: "off"
    property int size: Ap.pictogram
    property bool still: false

    readonly property bool lit: lamp === "lit"
    readonly property bool near: lamp === "near"
    readonly property color ink: lit ? Ap.surfaceRaised : near ? Ap.line : Ap.alpha(Ap.borderStrong, 0.55)
    /// The drawing takes five eighths of the tile
    readonly property real drawn: size * 0.625

    implicitWidth: size
    implicitHeight: size
    transform: Translate { x: give.dx; y: give.dy }

    Lift { id: give; kind: "give"; active: !root.still }

    Rectangle {
        anchors.fill: parent
        radius: root.size * 0.27
        color: root.lit ? Ap.line : root.near ? Ap.surfaceSunken : "transparent"
        Behavior on color { ColorAnimation { duration: Ap.ms(Ap.durBase) } }
    }
    Shape {
        x: (root.size - root.drawn) / 2
        y: x
        width: 24
        height: 24
        scale: root.drawn / 24
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeColor: "transparent"
            fillColor: root.ink
            fillRule: ShapePath.WindingFill
            Behavior on fillColor { ColorAnimation { duration: Ap.ms(Ap.durBase) } }
            PathSvg { path: Pictograms.path(root.name) }
        }
    }
}
