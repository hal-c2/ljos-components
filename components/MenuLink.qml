// A link of a Menu or a Sidebar: an icon, its text and a count or a badge
// at its end, lit where it is the page you are on (`current`). daisyUI's
// menu item (`menu-active`), shadcn's sidebar menu button.
//
// The Menu it is in sets its size and whether it is `compact` (only its
// icon, as a collapsed Sidebar draws it; its text is still what a screen
// reader reads, and a tooltip shows it).
//
//     MenuLink { text: t`Inbox`; iconName: "inbox"; current: true; trailing: "12" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls as C
import Ljos.Layout
import "look.ts" as L

C.AbstractButton {
    id: link

    // A Lucide icon's name, drawn before the text.
    property string iconName: ""
    // The page this link leads to is the one shown.
    property bool current: false
    // The colour a current link is filled with; `base` lights it with a
    // faint tint, as shadcn's sidebar does.
    property L.Color color: "base"
    // A short text at the end: a count, a key.
    property string trailing: ""
    property L.Size size: "md"
    // Only the icon, its text in a tooltip.
    property bool compact: false
    // Laid out in a column (as wide as it), or along a row.
    property bool vertical: true
    // The Menu, Sidebar or group it is in sets the above.
    readonly property bool inMenu: true

    readonly property real step: L.padding(size) * 0.75
    readonly property color ground: current
        ? (color === "base" ? Look.mix(Look.base200, Look.baseContent, 0.1) : Look.fill(color))
        : pressed ? rgba(Look.baseContent.r, Look.baseContent.g, Look.baseContent.b, 0.12)
        : hovered ? rgba(Look.baseContent.r, Look.baseContent.g, Look.baseContent.b, 0.07)
        : rgba(0, 0, 0, 0)
    readonly property color ink: current ? Look.content(color) : Look.baseContent

    hoverEnabled: true
    opacity: enabled ? 1 : 0.5
    implicitHeight: L.fieldHeight(size)
    readonly property real iconPart: iconName.length > 0 ? L.iconSize(size) + step : 0
    readonly property real endPart: trailing.length > 0 ? end.implicitWidth + step : 0
    implicitWidth: compact ? implicitHeight : 2 * step + iconPart + label.implicitWidth + endPart
    Layout.fillWidth: vertical && !compact

    Accessible.role: Accessible.Link
    Accessible.name: text
    Accessible.description: trailing
    Accessible.selectable: true
    Accessible.selected: current

    C.ToolTip.visible: compact && (hovered || visualFocus)
    C.ToolTip.text: text
    C.ToolTip.delay: 300

    background: Rectangle {
        radius: Look.radiusField
        fill: link.ground
        Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }

        Rectangle {
            anchors.fill: parent
            anchors.margins: -2
            radius: Look.radiusField + 2
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: link.visualFocus
        }
    }

    contentItem: Item {
        Row {
            id: line
            x: link.compact ? (link.width - width) / 2 : link.step
            height: parent.height
            spacing: link.step

            Glyph {
                visible: link.iconName.length > 0
                name: link.iconName
                size: L.iconSize(link.size)
                color: link.ink
                Layout.alignment: Align.VCenter
            }
            Text {
                id: label
                visible: !link.compact
                width: Math.max(0, Math.min(implicitWidth, link.width - 2 * link.step - link.iconPart - link.endPart))
                text: link.text
                color: link.ink
                font.size: L.fontSize(link.size)
                font.weight: link.current ? Font.DemiBold : Font.Normal
                elide: Text.ElideRight
                Accessible.ignored: true
                Layout.alignment: Align.VCenter
            }
        }
        Text {
            id: end
            visible: !link.compact && link.trailing.length > 0
            x: parent.width - width - link.step
            anchors.verticalCenter: parent.verticalCenter
            text: link.trailing
            color: link.current ? link.ink : Look.muted
            font.size: L.fontSize(link.size) - 1
            Accessible.ignored: true
        }
    }
}
