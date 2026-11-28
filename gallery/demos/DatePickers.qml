import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/calendar.ts" as C

Column {
    id: demo
    spacing: 12
    // Open from the start, for a picture of it.
    property bool shown: false
    // Ljós has no clock; a demo fixes its today.
    readonly property C.PlainDate today: ({ year: 2026, month: 11, day: 28 })

    Flow {
        width: demo.width
        spacing: 16
        DatePicker {
            id: due
            label: t`Due`
            today: demo.today
        }
        DatePicker {
            label: t`Starts`
            size: "sm"
            today: demo.today
            date: ({ year: 2026, month: 12, day: 3 })
        }
    }
    Text {
        text: due.text.length > 0 ? t`Due ${C.iso(due.date)}` : t`No due date yet.`
        color: Look.muted
        font.size: 14
    }
    // A moment after loading, as `ljos render` sizes the overlay after
    // Component.onCompleted (reported upstream).
    Timer { interval: 50; running: demo.shown; onTriggered: due.clicked() }
}
