// A bit of code in among words, as shadcn/ui's typography: monospace on a
// faint ground, so `npm install` stands apart from what is round it.
//
//     Row { Text { text: t`Run ` } InlineCode { text: "mise run setup" } }
import Ljos.Ui
import Ljos.Core
import Ljos.Design

Rectangle {
    id: code

    property string text: ""

    implicitWidth: mark.implicitWidth + 2 * 5
    implicitHeight: mark.implicitHeight + 2 * 2
    radius: 4
    // A little of the text in the base, so it shows on every base.
    fill: Look.mix(Look.base100, Look.baseContent, 0.07)

    Accessible.role: Accessible.StaticText
    Accessible.name: text

    Text {
        id: mark
        anchors.centerIn: parent
        text: code.text
        color: Look.baseContent
        font.family: "monospace"
        font.size: Typography.bodySize - 1
        font.weight: Font.DemiBold
        Accessible.ignored: true
    }
}
