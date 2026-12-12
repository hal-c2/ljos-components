import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/look.ts" as L

Column {
    id: demo
    spacing: 12

    Rating { label: t`Your rating`; value: 3 }
    Rating { label: t`Quality`; value: 4; color: "primary"; size: "lg"; clearable: true }
    Flow {
        width: demo.width
        spacing: 16
        Repeater {
            model: L.sizes
            Rating {
                required property string modelData
                label: modelData
                size: modelData
                value: 2
                color: "accent"
            }
        }
    }
    Rating { label: t`Reviews`; icon: "bookmark"; count: 7; value: 5; color: "success" }
    Rating { label: t`Average`; value: 4; readOnly: true; hint: t`From 120 reviews` }
}
