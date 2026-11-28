import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property bool narrow: width < 640
    readonly property real half: narrow ? width : (width - 32) / 2

    Timeline {
        width: demo.narrow ? demo.width : demo.width
        label: t`Releases`
        alternate: !demo.narrow
        boxed: true
        events: [
            { when: t`March 2024`, title: t`First release`, text: t`The editor, a file tree and a terminal.`, done: true },
            { when: t`June 2024`, title: t`Plugins`, text: t`Anyone can add a panel or a command.`, done: true },
            { when: t`October 2024`, title: t`Sync`, text: t`Settings follow you to every device.`, done: true },
            { when: t`Next spring`, title: t`Shared sessions`, text: t`Edit the same file with your team.`, iconName: "user" }
        ]
    }
    Timeline {
        width: demo.half
        label: t`Order`
        color: "success"
        events: [
            { when: t`09:12`, title: t`Order placed`, done: true },
            { when: t`11:40`, title: t`Packed`, done: true },
            { when: t`14:05`, title: t`Out for delivery`, iconName: "house" },
            { when: t`Expected by 18:00`, title: t`Delivered`, iconName: "circle-dashed" }
        ]
    }
    Timeline {
        width: demo.half
        label: t`Activity`
        color: "secondary"
        events: [
            { when: t`2 minutes ago`, title: t`Ada pushed 3 commits`, text: t`Fix the layout of the settings page on small screens`, iconName: "git-branch" },
            { when: t`1 hour ago`, title: t`Grace opened an issue`, iconName: "circle-alert" },
            { when: t`Yesterday`, title: t`Linus left a comment`, iconName: "message-square" }
        ]
    }
}
