import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/look.ts" as L

Flow {
    id: demo
    spacing: 16
    Repeater {
        model: L.sizes
        Spinner { required property string modelData; size: modelData; tone: "primary" }
    }
}
