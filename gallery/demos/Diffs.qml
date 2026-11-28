import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property bool narrow: width < 640
    readonly property real half: narrow ? width : (width - 32) / 2

    // The same word on two grounds.
    Diff {
        width: demo.half
        height: Math.round(demo.half * 9 / 16)
        label: t`The word on the primary colour and on the base`
        before: Rectangle {
            anchors.fill: parent
            fill: Look.primary
            Text {
                anchors.centerIn: parent
                text: "LJÓS"
                color: Look.primaryContent
                font.size: 72
                font.weight: Font.Black
            }
        }
        after: Rectangle {
            anchors.fill: parent
            fill: Look.base200
            Text {
                anchors.centerIn: parent
                text: "LJÓS"
                color: Look.baseContent
                font.size: 72
                font.weight: Font.Black
            }
        }
    }

    // A sketch of a page, and the page: each thing where the other has it.
    Diff {
        width: demo.half
        height: Math.round(demo.half * 9 / 16)
        label: t`The sketch and the finished page`
        before: Rectangle {
            id: sketch
            anchors.fill: parent
            fill: Look.base200
            Repeater {
                model: [[24, 28, 0.45], [24, 76, 1], [24, 104, 0.8]]
                Rectangle {
                    required property list<real> modelData
                    x: modelData[0] ?? 0
                    y: modelData[1] ?? 0
                    width: (sketch.width - 48) * (modelData[2] ?? 1)
                    height: 16
                    radius: 4
                    fill: "transparent"
                    border.width: 2
                    border.color: Look.muted
                }
            }
            Rectangle {
                x: sketch.width - 24 - width
                y: sketch.height - 24 - height
                width: 160; height: 40; radius: 8
                fill: "transparent"
                border.width: 2
                border.color: Look.muted
            }
        }
        after: Rectangle {
            id: page
            anchors.fill: parent
            fill: Look.base200
            Text {
                x: 24; y: 24
                text: t`Welcome back`
                color: Look.baseContent
                font.size: Typography.titleSize
                font.weight: Font.Bold
            }
            Text {
                x: 24; y: 72
                width: page.width - 48
                text: t`Three projects changed while you were away. Review them before the release on Friday.`
                color: Look.muted
                font.size: Typography.bodySize
                wrap: Text.WordWrap
                maximumLineCount: 2
                elide: Text.ElideRight
            }
            Button {
                x: page.width - 24 - width
                y: page.height - 24 - height
                width: 160
                text: t`Review changes`
                color: "primary"
            }
        }
    }

    // A picture, and the same picture warmed.
    Diff {
        width: 240
        height: 240
        label: t`Portrait, before and after warming`
        before: Image { anchors.fill: parent; source: url("portrait.png"); fillMode: Image.PreserveAspectCrop; Accessible.ignored: true }
        after: Item {
            anchors.fill: parent
            Image { anchors.fill: parent; source: url("portrait.png"); fillMode: Image.PreserveAspectCrop; Accessible.ignored: true }
            Rectangle { anchors.fill: parent; fill: Look.warning; opacity: 0.3 }
        }
    }
}
