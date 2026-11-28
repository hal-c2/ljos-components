// A strip of tabs, one of them current, in daisyUI's three styles:
// `border` (a line under the current tab), `lift` (the current tab a card
// raised from the line under the strip) and `box` (the strip a box, the
// current tab a raised piece of it). Built on TabBar, so a click chooses a
// tab, Tab reaches it and a screen reader reads a tab list of tabs.
//
// `model` is the tabs' texts; `icons`, if given, their glyphs. The mark of
// the current tab slides to the one chosen; with reduced motion it does not
// move, the old one fades out as the new one fades in.
//
//     Tabs { model: [t`Account`, t`Password`] }
//     Tabs { model: [t`Day`, t`Week`, t`Month`]; variant: "box"; color: "primary" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L

TabBar {
    id: bar

    // What a screen reader calls the strip, as daisyUI's `aria-label`.
    property string label: ""
    // "border", "lift" or "box".
    property string variant: "border"
    property L.Size size: "md"
    // The colour of the current tab's mark (`box`: its ground).
    property L.Color color: "base"
    // The texts of the tabs, and the name of a glyph for each (or none).
    property list<string> model: []
    property list<string> icons: []
    // The user chose the tab at `index`.
    signal activated(index: int)

    // Whether the mark slides to the current tab; `lift` has no mark of its
    // own to slide, and with reduced motion each tab's own fades instead.
    readonly property bool sliding: !Motion.reduced && variant !== "lift"

    readonly property real inset: variant === "box" ? 4 : 0

    // Each side, since the style's own vertical and horizontal padding
    // would win over `padding`.
    topPadding: inset
    bottomPadding: inset
    leftPadding: inset
    rightPadding: inset
    spacing: variant === "border" ? 2 : 0
    implicitHeight: L.fieldHeight(size) + 2 * inset

    Accessible.role: Accessible.PageTabList
    Accessible.name: label

    Repeater {
        model: bar.model
        Tab {
            required property string modelData
            required property int index
            // Named after the strip, so a test or an agent finds each tab.
            objectName: bar.objectName.length > 0 ? `${bar.objectName}-${index}` : ""
            text: modelData
            iconName: bar.icons[index] ?? ""
            variant: bar.variant
            size: bar.size
            color: bar.color
            sliding: bar.sliding
            onClicked: bar.activated(index)
        }
    }

    // A row of the tabs that scrolls when they do not fit and keeps the
    // current one in view. The sliding mark is its highlight, under the
    // tabs, which goes to the current one.
    contentItem: ListView {
        id: strip
        model: bar.contentModel
        currentIndex: bar.currentIndex
        spacing: bar.spacing
        orientation: ListView.Horizontal
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.AutoFlickIfNeeded
        highlightRangeMode: ListView.ApplyRange
        preferredHighlightBegin: 40
        preferredHighlightEnd: width - 40
        highlightFollowsCurrentItem: true
        highlightMoveDuration: bar.sliding ? Motion.moveSmall : 0
        highlightResizeDuration: bar.sliding ? Motion.moveSmall : 0
        highlight: Item {
            Rectangle {
                objectName: "mark"
                readonly property bool underline: bar.variant === "border"
                visible: bar.sliding
                y: underline ? parent.height - height : 0
                width: parent.width
                height: underline ? 2 : parent.height
                radius: underline ? 0 : Math.max(0, Look.radiusField - 2)
                fill: underline ? (bar.color === "base" ? Look.baseContent : Look.ink(bar.color, 3))
                    : bar.color === "base" ? Look.base100 : Look.fill(bar.color)
            }
        }
    }

    background: Rectangle {
        radius: bar.variant === "box" ? Look.radiusField + 2 : 0
        fill: bar.variant === "box" ? Look.base200 : rgba(0, 0, 0, 0)

        // The line under the strip, for `border` and `lift`.
        Rectangle {
            visible: bar.variant !== "box"
            y: parent.height - height
            width: parent.width
            height: Math.max(Look.border, 1)
            fill: Look.mix(Look.base300, Look.baseContent, 0.25)
        }
    }
}
