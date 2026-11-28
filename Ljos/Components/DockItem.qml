// One place of a Dock, as a Dock makes them from its `model`: an icon over
// its label, and a line under the icon while it is current.
//
//     DockItem { text: t`Inbox`; iconName: "inbox" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

TabButton {
    id: item

    property string iconName: ""
    property L.Size size: "md"
    property L.Color color: "base"
    // The line grows in from its middle; without it, it fades in.
    property bool growing: true

    readonly property color ink: checked
        ? (color === "base" ? Look.baseContent : Look.ink(color, 4.5))
        : Look.muted
    // The line under the icon, and how far it has grown and shown.
    readonly property real markWidth: mark.width * stretch.xScale
    readonly property real markOpacity: mark.opacity

    hoverEnabled: true
    opacity: enabled ? 1 : 0.5
    padding: 0

    Accessible.role: Accessible.PageTab
    Accessible.name: text

    contentItem: Item {
        Column {
            anchors.centerIn: parent
            spacing: 2
            Glyph {
                visible: item.iconName.length > 0
                name: item.iconName
                size: L.iconSize(item.size) + 4
                color: item.ink
                Layout.alignment: Align.HCenter
            }
            Item {
                width: 24
                height: 4
                Layout.alignment: Align.HCenter
                Rectangle {
                    id: mark
                    objectName: item.objectName.length > 0 ? item.objectName + "-mark" : ""
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 1
                    height: 2
                    radius: 1
                    width: 24
                    opacity: item.checked ? 1 : 0
                    fill: item.color === "base" ? Look.baseContent : Look.ink(item.color, 3)
                    transform: Scale {
                        id: stretch
                        origin.x: 12
                        xScale: !item.growing || item.checked ? 1 : 0
                        Behavior on xScale {
                            enabled: item.growing
                            NumberAnimation { duration: Motion.expandSmall; easing.type: Easing.OutCubic }
                        }
                    }
                    Behavior on opacity {
                        NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic }
                    }
                }
            }
            Text {
                text: item.text
                color: item.ink
                font.size: L.fontSize(item.size) - 1
                font.weight: item.checked ? Font.DemiBold : Font.Normal
                elide: Text.ElideRight
                Accessible.ignored: true
                Layout.alignment: Align.HCenter
                Behavior on color { ColorAnimation { duration: Motion.enterSmallFrequent } }
            }
        }
    }

    background: Rectangle {
        fill: item.pressed ? Look.mix(Look.base100, Look.baseContent, 0.08)
            : item.hovered ? Look.mix(Look.base100, Look.baseContent, 0.04)
            : rgba(0, 0, 0, 0)
        Rectangle {
            anchors.fill: parent
            anchors.margins: 2
            radius: Look.radiusField
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: item.visualFocus
        }
    }
}
