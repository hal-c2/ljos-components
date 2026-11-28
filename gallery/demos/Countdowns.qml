import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32

    // A clock of its own, so the demo counts while it is shown.
    property int remaining: 3 * 3600 + 24 * 60 + 59
    readonly property list<int> parts: [Math.floor(remaining / 3600), Math.floor(remaining / 60) % 60, remaining % 60]
    readonly property list<string> units: [t`hours`, t`min`, t`sec`]
    Timer {
        interval: 1000
        repeat: true
        running: demo.visible
        onTriggered: demo.remaining = demo.remaining > 0 ? demo.remaining - 1 : 3 * 3600 + 24 * 60 + 59
    }

    Column {
        spacing: 8
        Text { text: t`Sale ends in`; color: Look.muted; font.size: Typography.captionSize }
        Row {
            spacing: 12
            Repeater {
                model: 3
                Rectangle {
                    id: unitBox
                    required property int index
                    width: 88; height: 96
                    radius: Look.radiusBox
                    fill: Look.neutral
                    Countdown {
                        y: 8
                        anchors.horizontalCenter: parent.horizontalCenter
                        value: demo.parts[unitBox.index]
                        digits: 2
                        fontSize: Typography.headlineSize
                        label: demo.units[unitBox.index]
                        ink: Look.neutralContent
                    }
                    Text {
                        y: 64
                        width: parent.width
                        align: Text.AlignHCenter
                        text: demo.units[unitBox.index]
                        color: Look.neutralContent
                        font.size: Typography.captionSize
                        elide: Text.ElideRight
                        Accessible.ignored: true
                    }
                }
            }
        }
    }

    Column {
        spacing: 8
        Text { text: t`Seconds`; color: Look.muted; font.size: Typography.captionSize }
        Countdown { value: demo.remaining % 60; digits: 2; color: "primary"; label: t`Seconds` }
    }

    Column {
        spacing: 8
        Text { text: t`Words that take turns`; color: Look.muted; font.size: Typography.captionSize }
        Row {
            spacing: 0
            Text { text: t`Made for `; color: Look.baseContent; font.size: Typography.titleSize; font.weight: Font.Bold }
            TextRotate {
                words: [t`designers`, t`teams`, t`agents`, t`everyone`]
                color: "primary"
                fontSize: Typography.titleSize
                fontWeight: Font.Bold
            }
        }
        Row {
            spacing: 6
            Text { text: t`Status:`; color: Look.muted; font.size: Typography.bodySize }
            TextRotate { words: [t`building`, t`testing`, t`shipping`]; interval: 1500; color: "success" }
        }
    }
}
