import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12
    // Open from the start, for a picture of it.
    property bool shown: false
    property string ran: ""

    Button {
        text: t`Open the command palette`
        variant: "outline"
        onClicked: finder.open()
    }
    Text {
        text: demo.ran.length > 0 ? t`Ran: ${demo.ran}` : t`Nothing run yet.`
        color: Look.muted
        font.size: 14
    }

    CommandPalette {
        id: finder
        commands: [
            { id: "new", title: t`New file`, group: t`File`, shortcut: "Ctrl+N" },
            { id: "open", title: t`Open file…`, group: t`File`, shortcut: "Ctrl+O" },
            { id: "save", title: t`Save`, group: t`File`, shortcut: "Ctrl+S" },
            { id: "theme", title: t`Change theme`, group: t`View`, keywords: [t`dark`, t`light`] },
            { id: "zoom-in", title: t`Zoom in`, group: t`View`, shortcut: "Ctrl++" },
            { id: "zoom-out", title: t`Zoom out`, group: t`View`, shortcut: "Ctrl+-" },
            { id: "help", title: t`Keyboard shortcuts`, group: t`Help`, shortcut: "Ctrl+/" },
        ]
        onTriggered: (id: string) => demo.ran = id
    }
    // A moment after loading: `ljos render` gives the overlay its size
    // after Component.onCompleted, and a palette opened before it would
    // keep a width of 0 to centre on (reported upstream).
    Timer { interval: 50; running: demo.shown; onTriggered: finder.open() }
}
