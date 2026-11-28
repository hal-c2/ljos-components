// A row of a DropdownMenu: its text, an icon before it (`iconName`, a
// Lucide mark), the keys that run it muted at its end (`shortcut`), a
// check where it toggles (`checkable`), and red where it destroys
// something (`destructive`). Rows without an icon keep the icons' column
// when another row has one, so the labels line up.
//
//     DropdownItem { text: t`Copy`; iconName: "copy"; shortcut: "Ctrl+C"; onTriggered: doc.copy() }
import Ljos.Ui
import Ljos.Core
import Ljos.Controls as C

C.MenuItem {
    id: row

    readonly property color ink: destructive ? Look.fill("error") : Look.baseContent
    readonly property color faint: destructive ? Look.fill("error") : Look.muted
    // The row the pointer or the keys are on.
    readonly property bool lit: highlighted || hovered || visualFocus
    readonly property color ground: !lit ? rgba(0, 0, 0, 0)
        : destructive ? Look.soft("error")
        : Look.mix(Look.base100, Look.baseContent, 0.1)

    implicitWidth: leftPadding + rightPadding + implicitContentWidth
    implicitHeight: 32
    leftPadding: 8
    rightPadding: 8
    spacing: 8

    indicator: Item {}

    contentItem: Item {
        id: line
        readonly property bool marked: row.iconName.length > 0
        readonly property real gutter: marked || row.iconSpace ? 16 + row.spacing : 0
        readonly property real end: (row.shortcut.length > 0 ? keys.implicitWidth + 16 : 0)
            + (row.checkable ? 16 + row.spacing : 0)
        implicitWidth: gutter + label.implicitWidth + end
        implicitHeight: 20

        Glyph {
            visible: line.marked
            y: (line.height - height) / 2
            name: row.iconName
            size: 16
            color: row.faint
        }
        Text {
            id: label
            x: line.gutter
            width: line.width - line.gutter - line.end
            height: line.height
            text: row.text
            color: row.ink
            font.size: 14
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
            Accessible.ignored: true
        }
        Text {
            id: keys
            visible: row.shortcut.length > 0
            x: line.width - width - (row.checkable ? 16 + row.spacing : 0)
            height: line.height
            text: row.shortcut
            color: Look.muted
            font.size: 12
            verticalAlignment: Text.AlignVCenter
            Accessible.ignored: true
        }
        Glyph {
            visible: row.checkable && row.checked
            x: line.width - width
            y: (line.height - height) / 2
            name: "check"
            size: 16
            color: row.ink
        }
    }

    background: Rectangle {
        implicitHeight: 32
        radius: Look.radiusField
        fill: row.ground
    }
}
