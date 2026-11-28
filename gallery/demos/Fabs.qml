import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

Row {
    id: demo
    spacing: 16

    // A pane standing for a window, with its button in the corner, open.
    Rectangle {
        width: Math.min(320, (demo.width - demo.spacing) / 2)
        height: 280
        radius: Look.radiusBox
        fill: Look.base200
        Fab {
            id: open
            x: parent.width - width - 16
            y: parent.height - height - 16
            text: t`Create`
            model: [t`Photo`, t`Note`, t`Folder`]
            icons: ["image", "pencil", "folder"]
            Component.onCompleted: open.open()
        }
    }
    Rectangle {
        width: Math.min(320, (demo.width - demo.spacing) / 2)
        height: 280
        radius: Look.radiusBox
        fill: Look.base200
        Fab {
            x: parent.width - width - 16
            y: parent.height - height - 16
            text: t`Share`
            iconName: "external-link"
            color: "secondary"
            size: "md"
            labelled: false
            model: [t`Link`, t`Message`]
            icons: ["link", "message-square"]
        }
    }
}
