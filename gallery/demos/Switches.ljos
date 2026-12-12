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
            Switch { required property string modelData; text: modelData; color: modelData; checked: true }
        }
    }
    Row {
        spacing: 16
        Repeater {
            model: L.sizes
            Switch { required property string modelData; text: modelData; size: modelData; Layout.alignment: Align.VCenter; color: "accent"; checked: modelData !== "xs" }
        }
    }
    Flow {
        width: demo.width
        spacing: 16
        Switch { text: t`Wi-Fi`; hint: t`Joins known networks.` }
        Switch { text: t`Locked`; checked: true; enabled: false }
    }
}
