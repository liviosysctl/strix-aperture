// Desktop 0 as a whole: the wall, and on it the greeting, the plates on their cells and, when a
// core asks something, one piece of smoked glass. arrive() plays the one large motion of the
// system: the lights flicker on, the lens opens, the greeting writes itself, the plates rise in
// turn, smoked glass slips in last. The bar stands in the first column of cells and is the
// host's: its pieces are Piece.
//   Desk { id: desk; Greeting { … } Plate { cellX: 1; cellY: 2; … } SmokedGlass { … } }
import QtQuick

Item {
    id: root

    /// What stands on a desk finds it by this
    readonly property bool apDesk: true
    default property alias content: stage.data
    /// The plate that is open to the size of a window, or null: one at a time
    property Item openPlate: null

    /// Everything on the desk arrives in its turn
    signal arriving()
    function arrive() {
        wall.arrive()
        root.arriving()
    }

    /// A plate says it opened: the one that was open closes
    function opened(plate) {
        if (root.openPlate && root.openPlate !== plate) root.openPlate.open = false
        root.openPlate = plate
    }
    function closed(plate) {
        if (root.openPlate === plate) root.openPlate = null
    }

    Wall { id: wall; anchors.fill: parent }
    Item { id: stage; anchors.fill: parent }
}
