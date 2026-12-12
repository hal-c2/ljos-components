import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/look.ts" as L

Column {
    id: demo
    spacing: 12

    Flow {
        width: demo.width
        spacing: 8
        Toggle { text: t`Favourite`; iconName: "star"; square: true; checked: true }
        Toggle { text: t`Bookmark`; iconName: "bookmark"; square: true }
        Toggle { text: t`Pin`; iconName: "pin"; square: true; variant: "outline" }
        Toggle { text: t`Wrap lines`; variant: "outline"; checked: true }
        Toggle { text: t`Preview`; iconName: "eye" }
    }
    Flow {
        width: demo.width
        spacing: 8
        Repeater {
            model: ["primary", "secondary", "accent", "info", "success"]
            Toggle {
                required property string modelData
                text: modelData
                color: modelData
                checked: true
            }
        }
    }
    Flow {
        width: demo.width
        spacing: 8
        Repeater {
            model: L.sizes
            Toggle {
                required property string modelData
                text: modelData
                size: modelData
                iconName: "star"
                variant: "outline"
            }
        }
        Toggle { text: t`Disabled`; enabled: false; checked: true }
    }
}
