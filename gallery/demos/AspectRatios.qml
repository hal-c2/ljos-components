import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property bool narrow: width < 640

    // A picture at 16:9, cropped to it, with round corners.
    Column {
        width: demo.narrow ? demo.width : (demo.width - 32) / 2
        spacing: 8
        AspectRatio {
            width: parent.width
            ratio: 16 / 9
            radius: Look.radiusBox
            Image { anchors.fill: parent; source: url("portrait.png"); fillMode: Image.PreserveAspectCrop; Accessible.name: t`A portrait` }
        }
        Text { text: t`16:9, the picture cropped to fill it`; font.size: Typography.captionSize; color: Look.muted; width: parent.width; elide: Text.ElideRight }
    }

    // Shapes side by side, each following the width it gets.
    Row {
        id: shapes
        width: demo.narrow ? demo.width : (demo.width - 32) / 2
        spacing: 16
        readonly property real cell: (width - 32) / 3
        readonly property list<real> ratios: [1, 3 / 4, 9 / 16]
        readonly property list<string> names: [t`1:1`, t`3:4`, t`9:16`]
        Repeater {
            model: shapes.ratios.length
            Column {
                id: shape
                required property int index
                width: shapes.cell
                spacing: 8
                AspectRatio {
                    width: shape.width
                    ratio: shapes.ratios[shape.index] ?? 1
                    Rectangle {
                        anchors.fill: parent
                        fill: Look.base200
                        border.width: Look.border
                        border.color: Look.base300
                        radius: Look.radiusField
                    }
                }
                Text {
                    text: shapes.names[shape.index] ?? ""
                    font.size: Typography.captionSize
                    color: Look.muted
                    width: shape.width
                    align: Text.AlignHCenter
                    elide: Text.ElideRight
                }
            }
        }
    }
}
