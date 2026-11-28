// A quotation set apart, as shadcn/ui's typography: a line down its start
// edge and the words in italics beside it, wrapping at its width. A screen
// reader reads it as a block quote.
//
//     Blockquote { width: parent.width; text: t`"After all," he said, "everyone enjoys a good joke."` }
import Ljos.Ui
import Ljos.Core
import Ljos.Design

Item {
    id: quote

    property string text: ""
    // Who said it, under the words; nothing when empty.
    property string source: ""

    readonly property real bar: 2
    readonly property real gap: 24
    readonly property bool mirrored: quote.LayoutMirroring.enabled

    implicitWidth: 320
    implicitHeight: words.implicitHeight + (source.length > 0 ? 8 + who.implicitHeight : 0)

    Accessible.role: Accessible.BlockQuote
    Accessible.name: source.length > 0 ? `${text} ${source}` : text

    Rectangle {
        x: quote.mirrored ? quote.width - quote.bar : 0
        width: quote.bar
        height: quote.height
        fill: Look.base300
    }
    Text {
        id: words
        x: quote.mirrored ? 0 : quote.gap
        width: quote.width - quote.gap
        text: quote.text
        color: Look.baseContent
        font.size: Typography.bodySize
        font.italic: true
        lineHeight: Typography.bodyLineHeight + 4
        lineHeightMode: Text.FixedHeight
        wrap: Text.WordWrap
        Accessible.ignored: true
    }
    Text {
        id: who
        visible: quote.source.length > 0
        x: words.x
        y: words.height + 8
        width: words.width
        text: `— ${quote.source}`
        color: Look.muted
        font.size: Typography.captionSize
        elide: Text.ElideRight
        Accessible.ignored: true
    }
}
