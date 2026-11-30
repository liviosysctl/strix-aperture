// The one hair line that may part the rows of a plate from its last line.
import QtQuick

Item {
    width: parent ? parent.width : 0
    height: 16
    Rectangle { y: 7; width: parent.width; height: Ap.lineHair; color: Ap.border }
}
