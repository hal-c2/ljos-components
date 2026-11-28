// One choice of several: a ring that fills with a dot when chosen. Built
// on RadioButton, so a click or Space chooses it and the others in its
// parent (or its ButtonGroup) let go. RadioGroup puts a list of them under
// a label.
//
//     Radio { text: t`Monthly`; checked: true; color: "primary" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L

RadioButton {
    id: radio

    property L.Color color: "base"
    property L.Size size: "md"
    // Read with its name by a screen reader.
    property string hint: ""

    readonly property color mark: Look.ink(color === "base" ? "neutral" : color, 3)
    readonly property real side: Math.round(L.selectorSize(size) * 0.8)
    // How the dot shows: it grows in, or with reduced motion only fades in
    // at its full size.
    readonly property real dotScale: dot.scale
    readonly property real dotOpacity: dot.opacity

    hoverEnabled: true
    padding: 0
    spacing: L.padding(size) / 2
    implicitHeight: L.fieldHeight(size)
    implicitWidth: text.length > 0 ? label.implicitWidth : side
    opacity: enabled ? 1 : 0.5

    Accessible.role: Accessible.RadioButton
    Accessible.name: text
    Accessible.description: hint

    indicator: Rectangle {
        id: ring
        x: radio.mirrored ? radio.width - width : 0
        y: (radio.height - height) / 2
        width: radio.side
        height: radio.side
        radius: width / 2
        fill: radio.hovered && !radio.checked ? Look.mix(Look.base100, Look.base200, 0.6) : Look.base100
        border.width: Math.max(Look.border, 1)
        // daisyUI's radio: the edge and the dot in the colour when chosen,
        // a line's 3:1 on the base either way.
        border.color: radio.checked ? radio.mark : Look.mix(Look.base300, Look.baseContent, 0.4)
        Behavior on border.color { ColorAnimation { duration: Motion.enterSmallFrequent } }

        Rectangle {
            id: dot
            anchors.centerIn: parent
            width: parent.width / 2
            height: width
            radius: width / 2
            fill: radio.mark
            opacity: radio.checked ? 1 : 0
            scale: radio.checked || Motion.reduced ? 1 : 0.3
            Behavior on opacity { NumberAnimation { duration: Motion.enterSmallFrequent; easing.type: Easing.OutCubic } }
            Behavior on scale {
                enabled: !Motion.reduced
                NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic }
            }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: -3
            radius: width / 2
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: radio.visualFocus
        }
    }

    contentItem: Text {
        id: label
        leftPadding: radio.mirrored ? 0 : radio.side + radio.spacing
        rightPadding: radio.mirrored ? radio.side + radio.spacing : 0
        text: radio.text
        color: Look.baseContent
        font.size: L.fontSize(radio.size)
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        Accessible.ignored: true
    }
}
