// One tab, as Tabs makes them from its `model`. Its look (variant, size,
// colour) is set by the Tabs it is in; a Tab written by hand in a Tabs sets
// the same ones.
//
//     Tab { text: t`Files`; iconName: "folder"; variant: "box" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

TabButton {
    id: tab

    // "border", "lift" or "box", as Tabs.
    property string variant: "border"
    property L.Size size: "md"
    property L.Color color: "base"
    // Whether the strip's mark slides to the current tab. Without it (with
    // reduced motion) each tab shows its own mark, fading in and out where
    // it is.
    property bool sliding: false

    readonly property real markOpacity: ownMark.visible ? ownMark.opacity : 0
    readonly property color ink: checked
        ? (variant === "box" && color !== "base" ? Look.content(color)
           : color === "base" ? Look.baseContent : Look.ink(color, 4.5))
        : hovered ? Look.baseContent : Look.muted

    width: implicitWidth
    implicitHeight: L.fieldHeight(size)
    horizontalPadding: L.padding(size)
    verticalPadding: 0
    font.size: L.fontSize(size)
    hoverEnabled: true
    opacity: enabled ? 1 : 0.5

    Accessible.role: Accessible.PageTab
    Accessible.name: text

    contentItem: Row {
        spacing: L.padding(tab.size) / 3
        Glyph {
            visible: tab.iconName.length > 0
            name: tab.iconName
            size: L.iconSize(tab.size)
            color: tab.ink
            Layout.alignment: Align.VCenter
        }
        Text {
            // As wide as the heavier text, so the strip stays put as the
            // current tab changes.
            width: Math.max(implicitWidth, heavy.implicitWidth)
            height: tab.height
            text: tab.text
            color: tab.ink
            font.size: L.fontSize(tab.size)
            font.weight: tab.checked ? Font.DemiBold : Font.Normal
            align: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
            Accessible.ignored: true
            Behavior on color { ColorAnimation { duration: Motion.enterSmallFrequent } }
        }
        Text {
            id: heavy
            visible: false
            text: tab.text
            font.size: L.fontSize(tab.size)
            font.weight: Font.DemiBold
            Accessible.ignored: true
        }
    }

    background: Rectangle {
        id: ground
        // `lift`: the current tab is a card raised from the line under the
        // strip, open at the bottom; the others are bare.
        readonly property bool lifted: tab.variant === "lift" && tab.checked
        readonly property real line: Math.max(Look.border, 1)
        radius: tab.variant === "box" ? Math.max(0, Look.radiusField - 2) : tab.variant === "lift" ? Look.radiusField : 0
        fill: tab.variant === "lift"
            ? (tab.checked ? Look.base100 : tab.hovered ? Look.mix(Look.base100, Look.base200, 0.6) : rgba(0, 0, 0, 0))
            : rgba(0, 0, 0, 0)
        // A lifted card stands on the line: square at the bottom.
        bottomLeftRadius: tab.variant === "lift" ? 0 : radius
        bottomRightRadius: tab.variant === "lift" ? 0 : radius
        border.width: lifted ? line : 0
        border.color: Look.mix(Look.base300, Look.baseContent, 0.25)
        Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }

        // The card's bottom edge is cut away, so it opens onto the strip.
        Rectangle {
            visible: ground.lifted
            x: ground.line
            y: ground.height - ground.line
            width: ground.width - 2 * ground.line
            height: ground.line
            fill: Look.base100
        }

        // The tab's own mark, in place of the strip's sliding one.
        Rectangle {
            id: ownMark
            readonly property bool underline: tab.variant === "border"
            visible: !tab.sliding && tab.variant !== "lift"
            y: underline ? ground.height - height : 0
            width: ground.width
            height: underline ? 2 : ground.height
            radius: underline ? 0 : ground.radius
            fill: underline ? (tab.color === "base" ? Look.baseContent : Look.ink(tab.color, 3))
                : tab.color === "base" ? Look.base100 : Look.fill(tab.color)
            opacity: tab.checked ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Motion.moveSmall; easing.type: Easing.InOutCubic } }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: -2
            radius: ground.radius + 2
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: tab.visualFocus
        }
    }
}
