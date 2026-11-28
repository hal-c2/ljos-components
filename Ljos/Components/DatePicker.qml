// A field that shows a date and opens a calendar to pick one. A click,
// Return, Space or Down opens a popover under it with the keyboard on the
// days; a pick sets the date and closes it, and Escape or a click outside
// closes it as it was. The date is written in the locale's long pattern.
// A screen reader hears a button named by the label that says it opens,
// whether it is open and, as its description, the date. Right to left
// (LayoutMirroring on it) the field and the calendar mirror, and Left on
// the days goes on a day.
//
//     DatePicker {
//         label: t`Due`
//         today: app.today
//         onPicked: (date: C.PlainDate) => task.due = date
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L
import "calendar.ts" as C

AbstractButton {
    id: picker

    property string label: t`Date`
    property string placeholder: t`Pick a date`
    property C.PlainDate date: C.none
    // Ljós has no clock: the app gives today for the calendar to mark.
    property C.PlainDate today: C.none
    property L.Size size: "md"
    // The locale's long pattern unless the app writes its own.
    property string pattern: Locale.current.dateFormat(Locale.LongFormat)
    // A day picked: `date` is already it.
    signal picked(date: C.PlainDate)

    readonly property string text: C.format(date, pattern, days.names)
    readonly property alias open: pop.visible

    implicitWidth: 260
    implicitHeight: L.fieldHeight(size)
    hoverEnabled: true
    focusPolicy: FocusPolicy.Strong
    // While it fades out it is still visible but no longer open: a click
    // then opens it again.
    onClicked: pop.opened ? pop.close() : pop.open()
    Keys.onPressed: (event: KeyEvent) => {
        if (event.key === Key.Return || event.key === Key.Enter || event.key === Key.Down) {
            pop.open()
            event.accepted = true
        }
    }

    Accessible.role: Accessible.Button
    Accessible.name: label
    Accessible.description: text.length > 0 ? text : placeholder
    Accessible.expandable: true
    Accessible.expanded: pop.visible

    background: Rectangle {
        radius: Look.radiusField
        fill: Look.base100
        border.width: picker.visualFocus || pop.visible ? 2 : Look.border
        border.color: picker.visualFocus || pop.visible ? Look.focusRing : Look.base300
    }
    contentItem: Item {
        Glyph {
            id: mark
            x: picker.mirrored ? parent.width - width - L.padding(picker.size) : L.padding(picker.size)
            anchors.verticalCenter: parent.verticalCenter
            name: "calendar"
            size: L.iconSize(picker.size)
            color: Look.muted
        }
        Text {
            x: picker.mirrored ? L.padding(picker.size) : mark.x + mark.width + 8
            width: parent.width - mark.width - 8 - 2 * L.padding(picker.size)
            align: picker.mirrored ? Text.AlignRight : Text.AlignLeft
            anchors.verticalCenter: parent.verticalCenter
            text: picker.text.length > 0 ? picker.text : picker.placeholder
            color: picker.text.length > 0 ? Look.baseContent : Look.muted
            font.size: L.fontSize(picker.size)
            elide: Text.ElideRight
            Accessible.ignored: true
        }
    }

    Popover {
        id: pop
        objectName: "popover"
        padding: 12
        focus: true
        // It grows in a little as it fades; with reduced motion the engine
        // keeps only the fade.
        enter: Transition {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Motion.enterPanelFrequent; easing.type: Easing.OutCubic }
            NumberAnimation { property: "scale"; from: 0.96; to: 1; duration: Motion.enterPanelFrequent; easing.type: Easing.OutCubic }
        }
        exit: Transition {
            NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Motion.exitPanelFrequent; easing.type: Easing.OutCubic }
        }
        onOpened: days.focusDays()
        onClosed: picker.forceActiveFocus()

        background: Rectangle {
            radius: Look.radiusBox
            fill: Look.base100
            border.width: Look.border
            border.color: Look.base300
        }
        contentItem: Calendar {
            id: days
            size: picker.size
            // Its own LayoutMirroring would read false where inherited.
            mirrored: picker.mirrored
            selected: picker.date
            today: picker.today
            onPicked: (date: C.PlainDate) => {
                picker.date = date
                pop.close()
                picker.picked(date)
            }
        }
    }
}
