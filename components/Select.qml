// A choice of one from a list, with its label above it and a hint or an
// error below, as Input has. Built on ComboBox, so the arrow keys, Space,
// Return and Escape work it, its list opens upward where there is no room
// below, and a screen reader reads it as a combo box named by its label.
//
//     Select { label: t`Country`; model: ["Iceland", "Norway"]; onActivated: (i) => pick(i) }
//     Select { label: t`Size`; model: sizes; size: "sm"; ghost: true }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Column {
    id: select

    property string label: ""
    property string hint: ""
    // Non-empty: the select is invalid, its edge turns to the error colour
    // and this text replaces the hint.
    property string error: ""
    property alias model: box.model
    property alias currentIndex: box.currentIndex
    readonly property alias currentText: box.currentText
    property alias textRole: box.textRole
    // Shown while nothing is chosen (currentIndex -1).
    property string placeholder: ""
    property L.Size size: "md"
    // The colour of its edge while it has the keyboard.
    property L.Color color: "base"
    // daisyUI's `select-ghost`: no edge or ground until it is hovered or
    // has the keyboard.
    property bool ghost: false
    readonly property alias box: box
    signal activated(index: int)

    readonly property bool invalid: error.length > 0

    implicitWidth: 280
    spacing: 6

    Text {
        visible: select.label.length > 0
        text: select.label
        color: Look.baseContent
        font.size: L.fontSize(select.size)
        font.weight: Font.Medium
        Accessible.ignored: true
    }

    ComboBox {
        id: box
        width: select.width
        implicitHeight: L.fieldHeight(select.size)
        leftPadding: L.padding(select.size) * 0.75
        rightPadding: L.padding(select.size) * 0.75 + L.iconSize(select.size) + 4
        font.size: L.fontSize(select.size)
        font.weight: Font.Normal
        displayText: currentIndex < 0 && select.placeholder.length > 0 ? select.placeholder : currentText
        enabled: select.enabled
        onActivated: (index: int) => select.activated(index)

        Accessible.name: select.label
        Accessible.description: select.invalid ? select.error : select.hint

        // Not editable (typing to filter is Combobox's), so its row is a
        // label, muted while it is the placeholder.
        contentItem: Text {
            text: box.displayText
            color: box.currentIndex < 0 ? Look.muted : Look.baseContent
            font.size: L.fontSize(select.size)
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
            Accessible.ignored: true
        }

        indicator: Glyph {
            x: box.width - width - L.padding(select.size) * 0.75
            y: (box.height - height) / 2
            name: "chevron-down"
            size: L.iconSize(select.size)
            color: Look.muted
            // Turns over while the list is open. With reduced motion it
            // stays as it is: the list opening already says so, and a
            // turning mark is movement with nothing to tell.
            rotation: box.popup.visible && !Motion.reduced ? 180 : 0
            Behavior on rotation { NumberAnimation { duration: Motion.moveSmallFrequent; easing.type: Easing.InOutCubic } }
        }

        background: Rectangle {
            readonly property bool lit: box.activeFocus || box.popup.visible
            radius: Look.radiusField
            fill: select.ghost && !lit && !box.hovered ? rgba(0, 0, 0, 0)
                : box.hovered && !lit ? Look.mix(Look.base100, Look.base200, 0.6)
                : Look.base100
            border.width: select.ghost && !lit && !select.invalid ? 0 : lit ? 2 : Look.border
            border.color: select.invalid ? Look.ink("error", 3)
                : lit ? (select.color === "base" ? Look.focusRing : Look.ink(select.color, 3))
                : Look.mix(Look.base300, Look.baseContent, 0.25)
            Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }
        }
    }

    Text {
        visible: select.invalid || select.hint.length > 0
        width: select.width
        text: select.invalid ? select.error : select.hint
        color: select.invalid ? Look.ink("error", 4.5) : Look.muted
        font.size: L.fontSize(select.size) - 1
        wrap: Text.WordWrap
        Accessible.ignored: true
    }
}
