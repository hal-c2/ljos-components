import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 24
    readonly property alias dock: main
    property int page: 0

    // A phone-sized screen with the dock along its bottom.
    Rectangle {
        width: 320
        height: 200
        // The bottom of a screen: the dock runs to its edges.
        topLeftRadius: Look.radiusBox
        topRightRadius: Look.radiusBox
        fill: Look.base200
        border.width: Look.border
        border.color: Look.base300
        clip: true
        Text {
            x: 20
            y: 20
            text: [t`Home`, t`Inbox`, t`Search`, t`Settings`][demo.page] ?? ""
            color: Look.baseContent
            font.size: 18
            font.weight: Font.DemiBold
        }
        Dock {
            id: main
            label: t`Main`
            y: parent.height - height - Look.border
            x: Look.border
            width: parent.width - 2 * Look.border
            model: [t`Home`, t`Inbox`, t`Search`, t`Settings`]
            icons: ["house", "inbox", "search", "settings"]
            onActivated: index => demo.page = index
        }
    }

    Column {
        spacing: 16
        Dock {
            label: t`Small`
            width: 280
            size: "sm"
            color: "primary"
            model: [t`Home`, t`Alerts`, t`Me`]
            icons: ["house", "bell", "user"]
        }
        Dock {
            label: t`Extra small`
            width: 240
            size: "xs"
            color: "secondary"
            model: [t`Home`, t`Alerts`, t`Me`]
            icons: ["house", "bell", "user"]
        }
    }
}
