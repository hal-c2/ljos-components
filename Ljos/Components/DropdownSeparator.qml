// A faint line between the groups of a DropdownMenu.
import Ljos.Ui
import Ljos.Core
import Ljos.Controls as C

C.MenuSeparator {
    topPadding: 4
    bottomPadding: 4
    leftPadding: 0
    rightPadding: 0

    contentItem: Rectangle {
        implicitWidth: 188
        implicitHeight: 1
        fill: Look.base300
    }
}
