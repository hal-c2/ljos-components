// One of a list, chosen with a Radio each, under a label that names the
// group for a screen reader. The radios share a ButtonGroup, so choosing
// one lets go of the one before; `currentIndex` says which is chosen
// (-1 for none) and `activated` says the user chose one.
//
//     RadioGroup { label: t`Billing`; model: [t`Monthly`, t`Yearly`]; currentIndex: 0 }
//     RadioGroup { label: t`Size`; model: ["S", "M", "L"]; horizontal: true; color: "primary" }
import Ljos.Ui
import Ljos.Core
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Column {
    id: group

    property string label: ""
    property string hint: ""
    property string error: ""
    // The text of each choice.
    property list<string> model: []
    property int currentIndex: -1
    readonly property string currentText: model[currentIndex] ?? ""
    property L.Color color: "base"
    property L.Size size: "md"
    // The choices side by side, wrapping where they do not fit.
    property bool horizontal: false
    signal activated(index: int)

    readonly property bool invalid: error.length > 0

    spacing: 6
    Accessible.role: Accessible.Grouping
    Accessible.name: label
    Accessible.description: invalid ? error : hint

    Text {
        visible: group.label.length > 0
        text: group.label
        color: Look.baseContent
        font.size: L.fontSize(group.size)
        font.weight: Font.Medium
        Accessible.ignored: true
    }

    ButtonGroup { id: choices }

    Flow {
        width: group.width
        spacing: group.horizontal ? L.padding(group.size) : 0
        flow: group.horizontal ? Flow.LeftToRight : Flow.TopToBottom

        Repeater {
            model: group.model
            Radio {
                required property string modelData
                required property int index
                width: group.horizontal ? implicitWidth : group.width
                text: modelData
                color: group.color
                size: group.size
                checked: index === group.currentIndex
                ButtonGroup.group: choices
                onToggled: if (checked) {
                    group.currentIndex = index
                    group.activated(index)
                }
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
