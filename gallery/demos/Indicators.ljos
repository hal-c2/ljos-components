import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
import "../../Ljos/Components/look.ts" as L

Column {
    id: demo
    spacing: 20

    Flow {
        width: demo.width
        spacing: 16
        Repeater {
            model: L.colors
            Row {
                required property string modelData
                spacing: 6
                Status { color: modelData; Layout.alignment: Align.VCenter }
                Text { text: modelData; color: Look.baseContent; font.size: 14; Layout.alignment: Align.VCenter }
            }
        }
    }
    Flow {
        width: demo.width
        spacing: 16
        Row {
            spacing: 16
            Repeater {
                model: L.sizes
                Status { required property string modelData; size: modelData; color: "info"; Layout.alignment: Align.VCenter }
            }
        }
        Row {
            spacing: 8
            Status { color: "error"; pulse: true; label: t`Server down`; Layout.alignment: Align.VCenter }
            Text { text: t`Server down`; color: Look.baseContent; font.size: 14; Layout.alignment: Align.VCenter }
        }
        Row {
            spacing: 8
            Status { color: "success"; pulse: true; label: t`Live`; Layout.alignment: Align.VCenter }
            Text { text: t`Live`; color: Look.baseContent; font.size: 14; Layout.alignment: Align.VCenter }
        }
    }
    Flow {
        width: demo.width
        spacing: 32
        Indicator {
            mark: Badge { text: "12"; color: "error"; size: "sm" }
            Button { text: t`Inbox`; iconName: "inbox"; variant: "outline" }
        }
        Indicator {
            inset: 6
            mark: Status { color: "success"; size: "lg"; label: t`Online` }
            Avatar { name: "Ada Lovelace"; color: "primary" }
        }
        Indicator {
            horizontal: "center"
            mark: Badge { text: t`New`; color: "primary"; size: "sm" }
            Card { width: 200; title: t`Plan`; description: t`Pro, monthly` }
        }
        // Every place a mark can take, with room around for the marks
        // that stand out of it.
        Item {
            width: 260
            height: 124
            Indicator {
                x: 30
                y: 14
                horizontal: "start"; vertical: "top"
                mark: Badge { text: t`start top`; color: "secondary"; size: "xs" }
                Indicator {
                    horizontal: "end"; vertical: "bottom"
                    mark: Badge { text: t`end bottom`; color: "accent"; size: "xs" }
                    Indicator {
                        horizontal: "center"; vertical: "middle"
                        mark: Badge { text: t`center middle`; color: "info"; size: "xs" }
                        Rectangle { width: 200; height: 96; radius: Look.radiusBox; fill: Look.base200; border.width: Look.border; border.color: Look.base300 }
                    }
                }
            }
        }
    }
}
