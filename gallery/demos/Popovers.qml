import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias dimensions: sizes
    readonly property alias note: tip

    Button {
        id: dims
        text: t`Dimensions`
        variant: "outline"
        onClicked: sizes.opened ? sizes.close() : sizes.open()
        Popover {
            id: sizes
            title: t`Dimensions`
            description: t`Set the size of the layer.`
            Input { width: parent.width; label: t`Width`; text: "100%" }
            Input { width: parent.width; label: t`Height`; text: "25px" }
        }
    }
    Button {
        text: t`What is this?`
        variant: "ghost"
        onClicked: tip.opened ? tip.close() : tip.open()
        Popover {
            id: tip
            edge: Edge.Right
            title: t`Layers`
            description: t`Each layer draws over the ones before it. Drag one up the list to bring it forward.`
        }
    }
}
