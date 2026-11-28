import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 24
    readonly property alias carousel: featured

    Carousel {
        id: featured
        objectName: "featured"
        label: t`Featured`
        width: Math.min(demo.width, 640)
        height: width * 9 / 16

        Image { source: url("portrait.png"); fillMode: Image.PreserveAspectCrop; Accessible.name: t`A portrait` }
        Rectangle {
            fill: Look.fill("primary")
            Text { width: parent.width - 96; x: 48; y: (parent.height - height) / 2; align: Text.AlignHCenter; wrap: Text.WordWrap; text: t`Ship on Friday`; color: Look.content("primary"); font.size: 28; font.weight: Font.Bold }
        }
        Rectangle {
            fill: Look.fill("secondary")
            Text { width: parent.width - 96; x: 48; y: (parent.height - height) / 2; align: Text.AlignHCenter; wrap: Text.WordWrap; text: t`Reshape it while it runs`; color: Look.content("secondary"); font.size: 28; font.weight: Font.Bold }
        }
        Rectangle {
            fill: Look.fill("accent")
            Text { width: parent.width - 96; x: 48; y: (parent.height - height) / 2; align: Text.AlignHCenter; wrap: Text.WordWrap; text: t`Follow every theme`; color: Look.content("accent"); font.size: 28; font.weight: Font.Bold }
        }
    }

    Carousel {
        label: t`Cards`
        loop: true
        arrows: false
        width: Math.min(demo.width, 320)
        height: 180

        Repeater {
            model: [t`Mon`, t`Tue`, t`Wed`, t`Thu`, t`Fri`]
            Rectangle {
                id: card
                required property string modelData
                fill: Look.base300
                Text { width: parent.width - 96; x: 48; y: (parent.height - height) / 2; align: Text.AlignHCenter; wrap: Text.WordWrap; text: card.modelData; color: Look.baseContent; font.size: 22; font.weight: Font.DemiBold }
            }
        }
    }
}
