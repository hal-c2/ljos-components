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
            model: L.sizes
            Kbd { required property string modelData; text: modelData; size: modelData }
        }
    }
    Flow {
        width: demo.width
        spacing: 16
        Kbd { keys: ["Ctrl", "K"] }
        Kbd { keys: ["Alt", "Shift", "P"] }
        Kbd { text: t`Esc` }
        Row {
            spacing: 6
            Text { text: t`Press`; color: Look.muted; Layout.alignment: Align.VCenter }
            Kbd { text: "/"; size: "sm"; Layout.alignment: Align.VCenter }
            Text { text: t`to search`; color: Look.muted; Layout.alignment: Align.VCenter }
        }
    }
}
