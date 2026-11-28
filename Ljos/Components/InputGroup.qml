// A text field with things fixed at its start and end inside the one
// frame, as shadcn's input group and daisyUI's input with a label inside:
// a glyph, a word ("https://", "kg"), or buttons put in it. The label above
// names the field for a screen reader and the words at its ends are read
// with the hint, so "kg" is not lost. The frame takes the focus ring
// while the field has the keyboard; the edge's colour fades, nothing moves.
//
//     InputGroup { label: t`Search`; startIcon: "search"; placeholder: t`Find a file` }
//     InputGroup { label: t`Site`; prefix: "https://"; suffix: ".com" }
//     InputGroup { label: t`Link`; text: url; Button { text: t`Copy`; iconName: "copy"; square: true; variant: "ghost"; size: "sm" } }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Column {
    id: group

    property string label: ""
    property string hint: ""
    // Non-empty: the field is invalid, its edge turns to the error colour
    // and this text replaces the hint.
    property string error: ""
    // Glyphs and words fixed at the start and the end.
    property string startIcon: ""
    property string endIcon: ""
    property string prefix: ""
    property string suffix: ""
    property alias text: field.text
    property alias placeholder: field.placeholderText
    property alias echoMode: field.echoMode
    property alias readOnly: field.readOnly
    property L.Size size: "md"
    property L.Color color: "base"
    // Buttons and other things put at the end, inside the frame.
    default property alias actions: ends.data
    readonly property alias field: field
    // The frame's edge, as it is now (it fades to the focus colour).
    readonly property color edge: frame.border.color
    signal accepted()

    readonly property bool invalid: error.length > 0
    readonly property string spoken: [prefix.length > 0 ? t`Starts with ${prefix}` : "",
        suffix.length > 0 ? t`Ends with ${suffix}` : "", invalid ? error : hint]
        .filter((s: string) => s.length > 0).join(". ")

    implicitWidth: 280
    spacing: 6

    Text {
        visible: group.label.length > 0
        text: group.label
        color: Look.baseContent
        font.size: L.fontSize(group.size)
        font.weight: Font.Medium
        Accessible.ignored: true
    }

    Rectangle {
        id: frame
        width: group.width
        height: L.fieldHeight(group.size)
        radius: Look.radiusField
        fill: Look.base100
        border.width: field.activeFocus ? 2 : Math.max(Look.border, 1)
        border.color: group.invalid ? Look.ink("error", 3)
            : field.activeFocus ? (group.color === "base" ? Look.focusRing : Look.ink(group.color, 3))
            : Look.mix(Look.base300, Look.baseContent, 0.25)
        Behavior on border.color { ColorAnimation { duration: Motion.enterSmallFrequent } }

        Row {
            id: line
            anchors.fill: parent
            anchors.leftMargin: L.padding(group.size) * 0.75
            anchors.rightMargin: ends.children.length > 0 ? 4 : L.padding(group.size) * 0.75
            spacing: L.padding(group.size) / 2

            Glyph {
                id: lead
                visible: group.startIcon.length > 0
                name: group.startIcon
                size: L.iconSize(group.size)
                color: Look.muted
                Layout.alignment: Align.VCenter
            }
            Text {
                id: prefixText
                visible: group.prefix.length > 0
                text: group.prefix
                color: Look.muted
                font.size: L.fontSize(group.size)
                Layout.alignment: Align.VCenter
                Accessible.ignored: true
            }
            TextField {
                id: field
                // What is left of the line once the things at its ends
                // (and a gap after each) have their room.
                readonly property list<real> others: [lead.visible ? lead.width : -1,
                    prefixText.visible ? prefixText.width : -1, suffixText.visible ? suffixText.width : -1,
                    trail.visible ? trail.width : -1, ends.children.length > 0 ? ends.width : -1]
                    .filter((w: number) => w >= 0)
                width: line.width - others.reduce((a: number, b: number) => a + b + line.spacing, 0)
                height: line.height
                leftPadding: 0
                rightPadding: 0
                font.size: L.fontSize(group.size)
                color: Look.baseContent
                placeholderTextColor: Look.muted
                enabled: group.enabled
                onAccepted: group.accepted()
                background: Item {}
                Layout.alignment: Align.VCenter

                Accessible.name: group.label
                Accessible.description: group.spoken
            }
            Text {
                id: suffixText
                visible: group.suffix.length > 0
                text: group.suffix
                color: Look.muted
                font.size: L.fontSize(group.size)
                Layout.alignment: Align.VCenter
                Accessible.ignored: true
            }
            Glyph {
                id: trail
                visible: group.endIcon.length > 0
                name: group.endIcon
                size: L.iconSize(group.size)
                color: Look.muted
                Layout.alignment: Align.VCenter
            }
            Row {
                id: ends
                spacing: 2
                Layout.alignment: Align.VCenter
            }
        }
    }

    Text {
        visible: group.invalid || group.hint.length > 0
        width: group.width
        text: group.invalid ? group.error : group.hint
        color: group.invalid ? Look.ink("error", 4.5) : Look.muted
        font.size: L.fontSize(group.size) - 1
        wrap: Text.WordWrap
        Accessible.ignored: true
    }
}
