// A number that rolls to its next value, as daisyUI's countdown: each
// digit that changes rolls up to the new one, the others stay; with reduced
// motion a changing digit fades to the new one where it is. It only shows
// `value`; what counts is the app's (a Timer, a clock). A screen reader
// reads it as text, `label` and the number.
//
//     Countdown { value: seconds; digits: 2; label: t`Seconds` }
//
// Digits are one width, so the number does not shift as it counts.
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "look.ts" as L

Item {
    id: root

    property int value: 0
    // At least this many digits, with zeros in front: 2 shows 7 as 07.
    property int digits: 1
    property L.Color color: "base"
    property real fontSize: Typography.displaySize
    // What a screen reader says before the number.
    property string label: ""

    readonly property string text: `${Math.max(0, Math.floor(value))}`.padStart(digits, "0")
    // The digits' colour: 4.5:1 on the base. On a ground of a colour,
    // give that colour's content (`Look.content("neutral")`).
    property color ink: color === "base" ? Look.baseContent : Look.ink(color, 4.5)
    // Whether a change rolls, or with reduced motion fades.
    readonly property bool rolling: !Motion.reduced
    // The width each digit takes, that of the widest.
    readonly property real cell: zero.implicitWidth

    implicitWidth: text.length * cell
    implicitHeight: zero.implicitHeight

    Accessible.role: Accessible.StaticText
    Accessible.name: label.length > 0 ? `${label} ${text}` : text

    Text {
        id: zero
        visible: false
        text: "0"
        font.size: root.fontSize
        font.weight: Font.Bold
        Accessible.ignored: true
    }

    Row {
        LayoutMirroring.enabled: false
        Repeater {
            model: root.text.length
            Roll {
                required property int index
                objectName: root.objectName.length > 0 ? `${root.objectName}-${index}` : ""
                width: root.cell
                text: root.text[index] ?? ""
                color: root.ink
                font.size: root.fontSize
                font.weight: Font.Bold
            }
        }
    }
}
