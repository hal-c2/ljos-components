// A one-line text field with its label above it, a hint or an error
// below. The label names the field for a screen reader, and an error is
// read with it; the field is marked invalid while there is one.
//
//     Input { label: t`Email`; placeholder: "you@example.com"; error: Check.email(text) }
import Ljos.Ui
import Ljos.Core
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Column {
    id: input

    property string label: ""
    property string hint: ""
    // Non-empty: the field is invalid, its edge turns to the error colour
    // and this text replaces the hint.
    property string error: ""
    property alias text: field.text
    property alias placeholder: field.placeholderText
    property alias echoMode: field.echoMode
    property alias readOnly: field.readOnly
    property L.Size size: "md"
    property L.Color color: "base"
    readonly property alias field: field
    signal accepted()

    readonly property bool invalid: error.length > 0

    implicitWidth: 280
    spacing: 6

    Text {
        visible: input.label.length > 0
        text: input.label
        color: Look.baseContent
        font.size: L.fontSize(input.size)
        font.weight: Font.Medium
        Accessible.ignored: true
    }

    TextField {
        id: field
        width: input.width
        implicitHeight: L.fieldHeight(input.size)
        leftPadding: L.padding(input.size) * 0.75
        rightPadding: L.padding(input.size) * 0.75
        font.size: L.fontSize(input.size)
        color: Look.baseContent
        placeholderTextColor: Look.muted
        enabled: input.enabled
        onAccepted: input.accepted()

        Accessible.name: input.label
        Accessible.description: input.invalid ? input.error : input.hint

        background: Rectangle {
            radius: Look.radiusField
            fill: Look.base100
            border.width: field.activeFocus ? 2 : Look.border
            border.color: input.invalid ? Look.ink("error", 3)
                : field.activeFocus ? (input.color === "base" ? Look.focusRing : Look.ink(input.color, 3))
                : Look.mix(Look.base300, Look.baseContent, 0.25)
        }
    }

    Text {
        visible: input.invalid || input.hint.length > 0
        width: input.width
        text: input.invalid ? input.error : input.hint
        color: input.invalid ? Look.ink("error", 4.5) : Look.muted
        font.size: L.fontSize(input.size) - 1
        wrap: Text.WordWrap
        Accessible.ignored: true
    }
}
