// A box that is ticked or not, or partly (`tristate`, `checkState`), in
// one of the look's colours and five sizes. Built on CheckBox, so Space and
// a click toggle it, Tab reaches it and a screen reader reads it as a check
// box with its text and whether it is checked.
//
//     Checkbox { text: t`Remember me`; checked: true }
//     Checkbox { text: t`I agree`; color: "primary"; hint: t`You can leave at any time.` }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L

CheckBox {
    id: box

    property L.Color color: "base"
    property L.Size size: "md"
    // Read with its name by a screen reader.
    property string hint: ""

    readonly property bool marked: checkState !== CheckState.Unchecked
    // A box in `base` is ticked in the text's colour, as daisyUI's is.
    readonly property color mark: color === "base" ? Look.baseContent : Look.fill(color)
    readonly property color markInk: color === "base" ? Look.base100 : Look.content(color)
    readonly property real side: Math.round(L.selectorSize(size) * 0.8)
    // How the tick shows: it grows in, or with reduced motion only fades
    // in at its full size.
    readonly property real tickScale: tick.scale
    readonly property real tickOpacity: tick.opacity

    hoverEnabled: true
    padding: 0
    spacing: L.padding(size) / 2
    implicitHeight: L.fieldHeight(size)
    implicitWidth: text.length > 0 ? label.implicitWidth : side
    opacity: enabled ? 1 : 0.5

    Accessible.role: Accessible.CheckBox
    Accessible.name: text
    Accessible.description: hint

    indicator: Rectangle {
        id: square
        x: box.mirrored ? box.width - width : 0
        y: (box.height - height) / 2
        width: box.side
        height: box.side
        radius: Math.min(Look.radiusSelector, width / 4)
        fill: box.marked ? box.mark
            : box.hovered ? Look.mix(Look.base100, Look.base200, 0.6) : Look.base100
        border.width: Math.max(Look.border, 1)
        // The edge has a line's 3:1 on the base, checked or not.
        border.color: box.marked ? Look.ink(box.color === "base" ? "neutral" : box.color, 3)
            : Look.mix(Look.base300, Look.baseContent, 0.4)
        Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }

        Glyph {
            id: tick
            anchors.centerIn: parent
            name: box.checkState === CheckState.PartiallyChecked ? "minus" : "check"
            size: parent.width * 0.75
            strokeWidth: 3
            color: box.markInk
            opacity: box.marked ? 1 : 0
            scale: box.marked || Motion.reduced ? 1 : 0.5
            Behavior on opacity { NumberAnimation { duration: Motion.enterSmallFrequent; easing.type: Easing.OutCubic } }
            Behavior on scale {
                enabled: !Motion.reduced
                NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic }
            }
        }

        // The keyboard's place, outside the box so it shows on every fill.
        Rectangle {
            anchors.fill: parent
            anchors.margins: -3
            radius: square.radius + 3
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: box.visualFocus
        }
    }

    contentItem: Text {
        id: label
        leftPadding: box.mirrored ? 0 : box.side + box.spacing
        rightPadding: box.mirrored ? box.side + box.spacing : 0
        text: box.text
        color: Look.baseContent
        font.size: L.fontSize(box.size)
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        Accessible.ignored: true
    }
}
