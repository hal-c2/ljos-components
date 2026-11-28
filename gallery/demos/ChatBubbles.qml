import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12
    readonly property real column: Math.min(width, 640)

    ChatBubble {
        width: demo.column
        entering: false
        author: t`Ada Lovelace`; time: t`12:45`
        text: t`Did the build finish? The numbers on the second card looked wrong this morning.`
        Avatar { name: "Ada Lovelace"; size: "sm" }
    }
    ChatBubble {
        width: demo.column
        entering: false
        side: "end"; color: "primary"
        time: t`12:46`
        text: t`It did. The card reads the right table now.`
        footer: t`Seen at 12:47`
        Avatar { name: "Grace Hopper"; size: "sm"; color: "secondary" }
    }
    ChatBubble {
        width: demo.column
        entering: false
        author: t`Ada Lovelace`
        text: t`Lovely, thank you!`
        footer: t`Delivered`
        Avatar { name: "Ada Lovelace"; size: "sm" }
    }
    Flow {
        width: demo.column
        spacing: 8
        Repeater {
            model: ["neutral", "secondary", "accent", "info", "success", "warning", "error"]
            ChatBubble {
                required property string modelData
                entering: false
                tail: false
                color: modelData
                text: modelData
            }
        }
    }
}
