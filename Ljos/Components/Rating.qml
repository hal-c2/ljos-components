// A row of stars the user picks a number of, as daisyUI's rating. Built on
// Slider, so the arrow keys, Home and End and a screen reader move it, and
// a screen reader reads a slider named by `label` at its value out of
// `count`; a click on a star picks that many. A star being lit pops up to
// its size as it fills; with reduced motion it only fades in. Zero is no
// rating: the keys reach it, and a click on the star already picked clears
// it where `clearable`.
//
//     Rating { label: t`Your rating`; value: 3 }
//     Rating { label: t`Mood`; icon: "heart"; color: "error"; count: 5; clearable: true }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls as C
import Ljos.Layout
import "look.ts" as L

C.Slider {
    id: rating

    property string label: ""
    property string hint: ""
    property int count: 5
    // The mark each star is drawn with.
    property string icon: "star"
    property L.Color color: "warning"
    property L.Size size: "md"
    // A click on the star already picked clears the rating.
    property bool clearable: false
    // Shows a rating that cannot be changed.
    property bool readOnly: false
    // Off: dimmed and out of reach, as `enabled: false` is elsewhere.
    property bool interactive: true
    // The stars a pointer resting on one would pick, or -1.
    property int previewing: -1
    signal rated(stars: int)

    readonly property color lit: color === "base" ? Look.baseContent : Look.ink(color, 3)
    readonly property color unlit: Look.mix(Look.base100, Look.baseContent, 0.2)
    readonly property real star: L.iconSize(size) + 8

    from: 0
    to: count
    stepSize: 1
    snapMode: C.Slider.SnapAlways
    // Read only: it takes no input, yet shows at full strength, as a
    // disabled control would not.
    enabled: !readOnly && interactive
    opacity: enabled || readOnly ? 1 : 0.5
    padding: 0
    implicitWidth: row.implicitWidth
    implicitHeight: star + 4
    onMoved: rating.rated(Math.round(value))

    Accessible.name: label
    Accessible.description: [hint, t`${Math.round(value)} of ${count}`].filter((s: string) => s.length > 0).join(". ")

    handle: Item {}
    background: Item {
        implicitWidth: row.implicitWidth
        implicitHeight: row.implicitHeight
        Row {
            id: row
            anchors.verticalCenter: parent.verticalCenter
            spacing: 2
            Repeater {
                model: rating.count
                Item {
                    id: slot
                    required property int index
                    readonly property bool on: index < (rating.previewing >= 0 ? rating.previewing : Math.round(rating.value))
                    // How far the lit star has popped up and shown.
                    readonly property real pop: litStar.scale
                    readonly property real shown: litStar.opacity
                    objectName: rating.objectName.length > 0 ? `${rating.objectName}-${index}` : ""
                    width: rating.star
                    height: rating.star

                    Glyph {
                        anchors.centerIn: parent
                        name: rating.icon
                        size: rating.star - 4
                        color: rating.unlit
                        filled: true
                        strokeWidth: 1
                    }
                    Glyph {
                        id: litStar
                        anchors.centerIn: parent
                        name: rating.icon
                        size: rating.star - 4
                        color: rating.lit
                        filled: true
                        strokeWidth: 1
                        opacity: slot.on ? 1 : 0
                        scale: slot.on || Motion.reduced ? 1 : 0.6
                        Behavior on opacity { NumberAnimation { duration: Motion.enterSmallFrequent; easing.type: Easing.OutCubic } }
                        Behavior on scale {
                            enabled: !Motion.reduced
                            NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic }
                        }
                    }
                    Hover {
                        enabled: !rating.readOnly
                        cursorShape: Cursor.PointingHand
                        onHoveredChanged: {
                            if (hovered) rating.previewing = slot.index + 1
                            else if (rating.previewing === slot.index + 1) rating.previewing = -1
                        }
                    }
                    Tap {
                        enabled: !rating.readOnly
                        onTapped: {
                            const picked = rating.clearable && Math.round(rating.value) === slot.index + 1 ? 0 : slot.index + 1
                            rating.value = picked
                            rating.forceActiveFocus()
                            rating.rated(picked)
                        }
                    }
                }
            }
        }
        // The keyboard's place, around the row.
        Rectangle {
            anchors.fill: row
            anchors.margins: -3
            radius: Look.radiusField
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: rating.visualFocus
        }
    }
}
