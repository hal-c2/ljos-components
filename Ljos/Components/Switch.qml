// On or off, as daisyUI's toggle: a track whose knob slides to the other
// end and takes the colour. Built on Switch, so Space and a click flip it,
// Tab reaches it and a screen reader reads it as a switch with its text and
// whether it is on. With reduced motion the knob does not slide: the one
// at the old end fades out as the one at the new end fades in.
//
//     Switch { text: t`Wi-Fi`; checked: true; color: "success" }
//     Switch { text: t`Dark mode`; size: "sm" }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L

Switch {
    id: toggle

    property L.Color color: "base"
    property L.Size size: "md"
    // Read with its name by a screen reader.
    property string hint: ""

    readonly property color mark: color === "base" ? Look.baseContent : Look.fill(color)
    readonly property color markInk: color === "base" ? Look.base100 : Look.content(color)
    readonly property real knobSide: Math.round(L.selectorSize(size) * 0.8) - 4
    readonly property real trackWidth: 2 * knobSide + 8
    // How it changes: the knob slides, or with reduced motion two knobs
    // cross-fade in place. `knobX` is where the sliding knob is; `onKnob`
    // is how much the knob at the on end shows.
    readonly property bool sliding: !Motion.reduced
    readonly property bool fading: Motion.reduced
    readonly property real knobX: knob.x
    readonly property real onKnob: sliding ? (checked ? 1 : 0) : onEnd.opacity

    hoverEnabled: true
    padding: 0
    spacing: L.padding(size) / 2
    implicitHeight: L.fieldHeight(size)
    implicitWidth: text.length > 0 ? label.implicitWidth : trackWidth
    opacity: enabled ? 1 : 0.5

    Accessible.role: Accessible.Switch
    Accessible.name: text
    Accessible.description: hint

    indicator: Rectangle {
        id: track
        x: toggle.mirrored ? toggle.width - width : 0
        y: (toggle.height - height) / 2
        width: toggle.trackWidth
        height: toggle.knobSide + 8
        radius: Math.min(Look.radiusSelector + 2, height / 2)
        // Off it is the base with a line's edge; on, the colour.
        fill: toggle.checked ? toggle.mark
            : toggle.hovered ? Look.mix(Look.base100, Look.base200, 0.6) : Look.base100
        border.width: Math.max(Look.border, 1)
        border.color: toggle.checked ? Look.ink(toggle.color === "base" ? "neutral" : toggle.color, 3)
            : Look.mix(Look.base300, Look.baseContent, 0.4)
        Behavior on fill { ColorAnimation { duration: Motion.moveSmall; easing.type: Easing.OutCubic } }

        readonly property real offX: 4
        readonly property real onX: width - toggle.knobSide - 4
        readonly property real knobRadius: Math.max(0, radius - 4)

        // The knob that slides.
        Rectangle {
            id: knob
            visible: toggle.sliding
            x: (toggle.checked !== toggle.mirrored) ? track.onX : track.offX
            y: 4
            width: toggle.knobSide
            height: toggle.knobSide
            radius: track.knobRadius
            fill: toggle.checked ? toggle.markInk : Look.muted
            Behavior on x { NumberAnimation { duration: Motion.moveSmall; easing.type: Easing.OutCubic } }
            Behavior on fill { ColorAnimation { duration: Motion.moveSmall; easing.type: Easing.OutCubic } }
        }
        // With reduced motion: one knob at each end, fading.
        Rectangle {
            id: offEnd
            visible: toggle.fading
            x: toggle.mirrored ? track.onX : track.offX
            y: 4
            width: toggle.knobSide
            height: toggle.knobSide
            radius: track.knobRadius
            fill: Look.muted
            opacity: toggle.checked ? 0 : 1
            Behavior on opacity { NumberAnimation { duration: Motion.moveSmall; easing.type: Easing.InOutCubic } }
        }
        Rectangle {
            id: onEnd
            visible: toggle.fading
            x: toggle.mirrored ? track.offX : track.onX
            y: 4
            width: toggle.knobSide
            height: toggle.knobSide
            radius: track.knobRadius
            fill: toggle.markInk
            opacity: toggle.checked ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Motion.moveSmall; easing.type: Easing.InOutCubic } }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: -3
            radius: track.radius + 3
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: toggle.visualFocus
        }
    }

    contentItem: Text {
        id: label
        leftPadding: toggle.mirrored ? 0 : toggle.trackWidth + toggle.spacing
        rightPadding: toggle.mirrored ? toggle.trackWidth + toggle.spacing : 0
        text: toggle.text
        color: Look.baseContent
        font.size: L.fontSize(toggle.size)
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        Accessible.ignored: true
    }
}
