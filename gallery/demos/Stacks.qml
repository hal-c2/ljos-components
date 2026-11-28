import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property bool narrow: width < 640
    readonly property real third: narrow ? width : (width - 64) / 3

    // Notices, the newest on top; the button deals the next one forward.
    Column {
        width: demo.third
        spacing: 12
        Stack {
            id: notices
            width: parent.width
            height: 136
            label: t`Notices`
            Card { size: "sm"; title: t`Build passed`; description: t`main at 4f2c1e, 2 minutes ago` }
            Card { size: "sm"; title: t`Review requested`; description: t`Sigrún asked you to look at the theme picker.` }
            Card { size: "sm"; title: t`Release notes drafted`; description: t`Ready for a read before Friday.` }
            Card { size: "sm"; title: t`Disk almost full`; description: t`Clear the build cache to free 4 GB.` }
        }
        Button {
            text: t`Next notice`
            size: "sm"
            variant: "outline"
            onClicked: notices.front = (notices.front + 1) % notices.count
        }
    }

    // Coloured tiles, the ones behind above.
    Stack {
        width: demo.third
        height: 136
        placement: "top"
        label: t`Colours`
        Rectangle { radius: Look.radiusBox; fill: Look.primary
            Text { anchors.centerIn: parent; text: t`Primary`; color: Look.primaryContent; font.size: Typography.titleSize; font.weight: Font.Bold } }
        Rectangle { radius: Look.radiusBox; fill: Look.secondary }
        Rectangle { radius: Look.radiusBox; fill: Look.accent }
    }

    // Toward the end, and toward the start.
    Row {
        spacing: 24
        Stack {
            width: 120
            height: 120
            placement: "end"
            label: t`Photos`
            Rectangle { radius: Look.radiusBox; fill: Look.neutral
                Glyph { anchors.centerIn: parent; name: "user"; size: 40; color: Look.neutralContent } }
            Rectangle { radius: Look.radiusBox; fill: Look.info }
            Rectangle { radius: Look.radiusBox; fill: Look.success }
        }
        Stack {
            width: 120
            height: 120
            placement: "start"
            Rectangle { radius: Look.radiusBox; fill: Look.base100; border.width: Look.border; border.color: Look.base300
                Glyph { anchors.centerIn: parent; name: "calendar"; size: 32; color: Look.muted } }
            Rectangle { radius: Look.radiusBox; fill: Look.base200; border.width: Look.border; border.color: Look.base300 }
            Rectangle { radius: Look.radiusBox; fill: Look.base300 }
        }
    }
}
