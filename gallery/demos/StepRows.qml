import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 24
    readonly property bool narrow: width < 640
    property int order: 1

    Steps {
        objectName: "checkout"
        width: demo.width
        label: t`Checkout`
        steps: [t`Register`, t`Choose plan`, t`Purchase`, t`Receive product`]
        current: demo.order
        navigable: true
        onActivated: index => demo.order = index
    }
    Row {
        spacing: 8
        Button { text: t`Back`; size: "sm"; variant: "outline"; enabled: demo.order > 0; onClicked: demo.order-- }
        Button { text: t`Next`; size: "sm"; color: "primary"; enabled: demo.order < 3; onClicked: demo.order++ }
    }
    Flow {
        width: demo.width
        spacing: 32
        Steps {
            width: demo.narrow ? demo.width : (demo.width - 32) / 2
            label: t`Shipping`
            color: "success"
            steps: [t`Ordered`, t`Packed`, t`Shipped`]
            current: 2
        }
        Steps {
            width: demo.narrow ? demo.width : (demo.width - 32) / 2
            label: t`Review`
            color: "accent"
            steps: [t`Draft`, t`Review`, t`Publish`]
            current: 0
        }
    }
    Steps {
        width: 260
        vertical: true
        label: t`Setup`
        color: "secondary"
        steps: [t`Create account`, t`Connect a repository`, t`Invite your team`, t`Deploy`]
        current: 2
    }
}
