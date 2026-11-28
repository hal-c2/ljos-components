import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 24
    readonly property real wide: Math.min(demo.width, 480)

    MockupCode {
        label: t`Installing`
        width: demo.wide
        prefix: "$"
        code: "npm i daisyui\ninstalling...\nDone!"
        highlights: [2]
        highlightColor: "success"
    }

    MockupCode {
        label: t`Main.qml`
        width: demo.wide
        numbered: true
        code: "import Ljos.Ui\n\nText {\n    text: t`Hello`\n}"
        highlights: [3]
    }

    MockupWindow {
        label: t`Settings`
        titled: true
        width: demo.wide
        height: 240
        Column {
            x: 24
            y: 24
            spacing: 12
            Text { text: t`Settings`; color: Look.baseContent; font.size: 18; font.weight: Font.DemiBold; Accessible.role: Accessible.Heading }
            Switch { text: t`Notifications`; checked: true }
            Button { text: t`Save`; color: "primary" }
        }
    }

    MockupBrowser {
        address: "https://ljos.dev"
        width: demo.wide
        height: 240
        bordered: false
        Rectangle {
            width: parent.width
            height: parent.height
            fill: Look.base100
            Text { x: 24; y: 24; text: t`Hello!`; color: Look.baseContent; font.size: 28; font.weight: Font.Bold }
        }
    }

    MockupPhone {
        label: t`Home screen`
        width: 260
        height: 520
        color: "primary"
        Text {
            width: parent.width
            y: parent.height / 2 - height
            text: t`It's Glowtime.`
            align: Text.AlignHCenter
            wrap: Text.WordWrap
            color: Look.content("primary")
            font.size: 22
            font.weight: Font.DemiBold
        }
    }
}
