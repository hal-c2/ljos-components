import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 24
    readonly property alias area: tags

    ScrollArea {
        id: tags
        label: t`Tags`
        bordered: true
        width: 200
        height: Math.min(280, implicitHeight)

        Column {
            x: 16
            width: 168
            topPadding: 12
            bottomPadding: 12
            Text { text: t`Tags`; color: Look.baseContent; font.size: 14; font.weight: Font.Medium; bottomPadding: 12; Accessible.role: Accessible.Heading }
            Repeater {
                model: 40
                Column {
                    id: tag
                    required property int index
                    width: 168
                    Text { text: "v1.2.0-beta." + (40 - tag.index); color: Look.baseContent; font.size: 14; topPadding: 6; bottomPadding: 6 }
                    Rectangle { width: 168; height: 1; fill: Look.base300 }
                }
            }
        }
    }

    ScrollArea {
        label: t`Colours`
        bordered: true
        showing: "always"
        width: Math.min(demo.width, 480)
        height: 214

        Row {
            x: 16
            y: 16
            spacing: 16
            rightPadding: 16
            Repeater {
                model: ["primary", "secondary", "accent", "neutral", "info", "success", "warning", "error"]
                Column {
                    id: swatch
                    required property string modelData
                    spacing: 8
                    Rectangle { width: 120; height: 150; radius: Look.radiusField; fill: Look.fill(swatch.modelData) }
                    Text { text: swatch.modelData; color: Look.muted; font.size: 12 }
                }
            }
        }
    }
}
