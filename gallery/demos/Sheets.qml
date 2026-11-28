import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias rightSheet: filters
    readonly property alias leftSheet: nav
    readonly property alias bottomSheet: share

    Button { text: t`Filters`; variant: "outline"; onClicked: filters.open() }
    Button { text: t`Menu`; variant: "outline"; iconName: "menu"; onClicked: nav.open() }
    Button { text: t`Share`; variant: "outline"; onClicked: share.open() }

    Sheet {
        id: filters
        side: "right"
        title: t`Filters`
        description: t`Narrow what the list shows.`
        Input { width: parent.width; label: t`Search`; text: "" }
        Input { width: parent.width; label: t`Owner`; text: "Ann Lee" }
        actions: [
            Button { text: t`Reset`; variant: "ghost"; onClicked: filters.reject() },
            Button { text: t`Apply`; color: "primary"; onClicked: filters.accept() }
        ]
    }
    Sheet {
        id: nav
        side: "left"
        size: "sm"
        title: t`Workspace`
        Button { width: parent.width; text: t`Projects`; variant: "ghost" }
        Button { width: parent.width; text: t`Members`; variant: "ghost" }
        Button { width: parent.width; text: t`Settings`; variant: "ghost" }
    }
    Sheet {
        id: share
        side: "bottom"
        title: t`Share this project`
        description: t`Anyone with the link can see it.`
        actions: [Button { text: t`Copy link`; color: "primary"; onClicked: share.accept() }]
    }
}
