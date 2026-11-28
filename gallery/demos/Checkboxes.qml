import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/look.ts" as L

Column {
    id: demo
    spacing: 8

    Flow {
        width: demo.width
        spacing: 16
        Repeater {
            model: L.colors
            Checkbox { required property string modelData; text: modelData; color: modelData; checked: true }
        }
    }
    Row {
        spacing: 16
        Repeater {
            model: L.sizes
            Checkbox { required property string modelData; text: modelData; size: modelData; Layout.alignment: Align.VCenter; color: "primary"; checked: modelData !== "xs" }
        }
    }
    Flow {
        width: demo.width
        spacing: 16
        Checkbox { text: t`Remember me` }
        Checkbox { text: t`Some files`; tristate: true; checkState: CheckState.PartiallyChecked; color: "secondary" }
        Checkbox { text: t`Locked`; checked: true; enabled: false }
    }
}
