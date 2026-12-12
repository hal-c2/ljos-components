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
        Repeater {
            model: L.colors
            Badge { required property string modelData; text: modelData; color: modelData }
        }
    }
    Flow {
        width: demo.width
        spacing: 8
        Repeater {
            model: L.variants.filter((v: string): boolean => v !== "ghost" && v !== "link")
            Badge { required property string modelData; text: modelData; color: "info"; variant: modelData }
        }
        Badge { text: "12"; color: "error"; size: "sm" }
        Badge { text: t`Starred`; iconName: "star"; color: "warning"; variant: "soft" }
    }
}
