import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 24
    readonly property bool narrow: width < 640
    readonly property real third: narrow ? width : (width - 48) / 3

    Empty {
        width: demo.third
        bordered: true
        iconName: "folder-open"
        title: t`No projects yet`
        description: t`You haven't made a project. Start by making your first one.`
        actionText: t`New project`
        secondaryActionText: t`Import`
    }
    Empty {
        width: demo.third
        bordered: true
        status: "loading"
        title: t`Loading your files`
        description: t`This takes a moment the first time.`
    }
    Empty {
        width: demo.third
        bordered: true
        status: "error"
        color: "error"
        title: t`Couldn't reach the server`
        description: t`Check your connection and try again.`
        actionText: t`Try again`
    }
}
