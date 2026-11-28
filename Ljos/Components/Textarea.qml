// Several lines of text, with a label, a hint or an error, as Input has.
//
//     Textarea { label: t`Message`; rows: 4 }
import Ljos.Ui
import Ljos.Core
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Column {
    id: area

    property string label: ""
    property string hint: ""
    property string error: ""
    property alias text: field.text
    property alias placeholder: field.placeholderText
    property alias readOnly: field.readOnly
    property L.Size size: "md"
    // How many lines it is high before it scrolls.
    property int rows: 3
    readonly property alias field: field

    readonly property bool invalid: error.length > 0

    implicitWidth: 320
    spacing: 6

    Text {
        visible: area.label.length > 0
        text: area.label
        color: Look.baseContent
        font.size: L.fontSize(area.size)
        font.weight: Font.Medium
        Accessible.ignored: true
    }

    TextArea {
        id: field
        width: area.width
        implicitHeight: area.rows * L.fontSize(area.size) * 1.5 + 2 * L.padding(area.size) * 0.6
        padding: L.padding(area.size) * 0.6
        font.size: L.fontSize(area.size)
        color: Look.baseContent
        placeholderTextColor: Look.muted
        wrapMode: TextEdit.Wrap

        Accessible.name: area.label
        Accessible.description: area.invalid ? area.error : area.hint

        background: Rectangle {
            radius: Look.radiusField
            fill: Look.base100
            border.width: field.activeFocus ? 2 : Look.border
            border.color: area.invalid ? Look.ink("error", 3)
                : field.activeFocus ? Look.focusRing
                : Look.mix(Look.base300, Look.baseContent, 0.25)
        }
    }

    Text {
        visible: area.invalid || area.hint.length > 0
        width: area.width
        text: area.invalid ? area.error : area.hint
        color: area.invalid ? Look.ink("error", 4.5) : Look.muted
        font.size: L.fontSize(area.size) - 1
        wrap: Text.WordWrap
        Accessible.ignored: true
    }
}
