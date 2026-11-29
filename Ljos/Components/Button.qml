// A button in one of the look's colours, in one of six variants, at one
// of five sizes, with an icon and a busy state. Built on AbstractButton,
// so Space presses it (Enter too once AbstractButton takes it), Tab reaches it and a screen reader reads it
// as a button with its text.
//
//     Button { text: t`Save`; color: "primary" }
//     Button { text: t`Delete`; color: "error"; variant: "outline"; size: "sm" }
//     Button { text: t`Saving`; color: "primary"; loading: true }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

AbstractButton {
    id: button

    property L.Color color: "base"
    property L.Variant variant: "solid"
    property L.Size size: "md"
    // Busy: a spinner takes the icon's place and presses do nothing.
    property bool loading: false
    // A Lucide icon's name, drawn before the text.
    property string iconName: ""
    // As wide as its parent gives it, the text centred.
    property bool wide: false
    // Square, for a button with an icon and no text (give it `text`
    // anyway: a screen reader reads that).
    property bool square: false
    // Round, for a button with an icon alone (a floating action button);
    // it is square as well.
    property bool circle: false
    // Its place in a joined row (Join), and whether the row stands up:
    // only the row's outer corners are round.
    property L.Joint joint: ""
    property bool jointVertical: false

    readonly property bool solid: variant === "solid"
    readonly property bool bare: variant === "ghost" || variant === "link"
    // A line in the ink around no ground: `outline`, and `dash` in dashes.
    readonly property bool lined: variant === "outline" || variant === "dash"
    readonly property color ground: solid ? Look.fill(color)
        : variant === "soft" ? Look.soft(color)
        : rgba(0, 0, 0, 0)
    readonly property color ink: solid ? Look.content(color)
        : variant === "ghost" ? Look.baseContent
        : Look.ink(color, 4.5)
    // Hover and press move a filled ground away from its ink, and give an
    // outline, a dash or a ghost the faint ground of its colour.
    readonly property color shown: !enabled ? ground
        : solid || variant === "soft"
            ? (pressed ? Look.shade(ground, ink, 0.16) : hovered ? Look.shade(ground, ink, 0.08) : ground)
        : variant === "link" ? ground
        : pressed ? Look.mix(Look.base100, Look.fill(color === "base" ? "neutral" : color), 0.2)
        : hovered ? Look.mix(Look.base100, Look.fill(color === "base" ? "neutral" : color), 0.1)
        : ground

    hoverEnabled: true
    enabled: !loading
    opacity: enabled || loading ? 1 : 0.5

    implicitHeight: L.fieldHeight(size)
    implicitWidth: square || circle ? implicitHeight
        : Math.max(implicitHeight, content.implicitWidth + 2 * L.padding(size))
    Layout.fillWidth: wide

    Accessible.role: Accessible.Button
    Accessible.name: text
    Accessible.description: loading ? t`Busy` : ""

    // A press gives a little, and only that little goes with reduced
    // motion: PressBehavior shortens the movement, the colours still fade.
    scale: pressed && !bare ? Motion.pressScale : 1
    PressBehavior on scale {}

    background: Rectangle {
        id: plate
        readonly property real r: button.circle ? height / 2 : Look.radiusField
        topLeftRadius: L.jointRadius(button.joint, button.jointVertical, "topLeft", r)
        topRightRadius: L.jointRadius(button.joint, button.jointVertical, "topRight", r)
        bottomLeftRadius: L.jointRadius(button.joint, button.jointVertical, "bottomLeft", r)
        bottomRightRadius: L.jointRadius(button.joint, button.jointVertical, "bottomRight", r)
        fill: button.shown
        border.width: button.lined ? Math.max(Look.border, 1) : button.solid && button.color === "base" ? Look.border : 0
        border.color: button.lined ? button.ink : Look.base300
        border.dash: button.variant === "dash" ? L.dashes : L.solidLine
        Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }

        // The keyboard's place, drawn outside the button so it shows on
        // every fill.
        Rectangle {
            anchors.fill: parent
            anchors.margins: -3
            radius: plate.r + 3
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: button.visualFocus
        }
    }

    contentItem: Item {
        id: content
        implicitWidth: row.width
        implicitHeight: row.height

        Row {
            id: row
            anchors.centerIn: parent
            spacing: L.padding(button.size) / 2

            Spinner {
                visible: button.loading
                running: button.loading
                size: button.size
                ink: button.ink
                Layout.alignment: Align.VCenter
            }
            Glyph {
                visible: !button.loading && button.iconName.length > 0
                name: button.iconName
                size: L.iconSize(button.size)
                color: button.ink
                Layout.alignment: Align.VCenter
            }
            Text {
                visible: !button.square && !button.circle && button.text.length > 0
                text: button.text
                color: button.ink
                font.size: L.fontSize(button.size)
                font.weight: Font.DemiBold
                font.underline: button.variant === "link"
                Layout.alignment: Align.VCenter
            }
        }
    }
}
