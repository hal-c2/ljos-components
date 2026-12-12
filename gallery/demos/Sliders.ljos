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
            Slider {
                required property string modelData
                required property int index
                width: Math.min(260, demo.width)
                label: modelData
                color: modelData
                value: 0.15 + index * 0.09
            }
        }
    }
    Flow {
        width: demo.width
        spacing: 16
        Repeater {
            model: L.sizes
            Slider { required property string modelData; width: Math.min(200, demo.width); label: modelData; size: modelData; color: "primary"; value: 0.6 }
        }
    }
    Flow {
        width: demo.width
        spacing: 24
        Slider { width: Math.min(260, demo.width); label: t`Volume`; from: 0; to: 10; stepSize: 1; value: 7; snapMode: Slider.SnapAlways; color: "accent" }
        Slider { height: 120; label: t`Level`; orientation: Orientation.Vertical; value: 0.3; color: "success" }
        Slider { width: Math.min(260, demo.width); label: t`Locked`; value: 0.4; enabled: false }
    }
}
