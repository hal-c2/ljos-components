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
            Button { required property string modelData; text: modelData; color: modelData }
        }
    }
    Flow {
        width: demo.width
        spacing: 8
        Repeater {
            model: L.variants
            Button { required property string modelData; text: modelData; color: "primary"; variant: modelData }
        }
    }
    Flow {
        width: demo.width
        spacing: 8
        Repeater {
            model: L.sizes
            Button { required property string modelData; text: modelData; size: modelData; color: "secondary" }
        }
    }
    Flow {
        width: demo.width
        spacing: 8
        Button { text: t`Saving`; color: "primary"; loading: true }
        Button { text: t`New`; iconName: "plus"; color: "accent" }
        Button { text: t`Settings`; iconName: "settings"; square: true; variant: "ghost" }
        Button { text: t`Disabled`; enabled: false }
    }
}
