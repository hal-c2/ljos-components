// A desktop window drawn around what is put in it, to show a screen of
// an app on a page: a bar with three dots and a title over its content.
// daisyUI's mockup-window.
//
// What it holds is live: it takes clicks and the focus as anywhere else.
// It is clipped square, inset from the rounded corners so they stay round.
//
//     MockupWindow {
//         label: t`Settings`
//         width: 480; height: 300
//         Text { anchors.centerIn: parent; text: t`Hello!` }
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout

Rectangle {
    id: frame

    // What a screen reader calls it, and the title on its bar.
    property string label: ""
    property bool titled: false
    default property alias content: body.data
    // Drawn on the base's ground with a line around it, or on a faint grey.
    property bool bordered: true

    readonly property real bar: 36
    readonly property real inset: Math.ceil(radius * 0.3)
    // Where what it holds is drawn, below the bar.
    readonly property real bodyWidth: body.width
    readonly property real bodyHeight: body.height

    implicitWidth: 480
    implicitHeight: 300
    radius: Look.radiusBox
    fill: bordered ? Look.base100 : Look.mix(Look.base200, Look.baseContent, 0.08)
    border.width: bordered ? Math.max(Look.border, 1) : 0
    border.color: Look.base300

    Accessible.role: Accessible.Grouping
    Accessible.name: label

    WindowDots {
        x: 16
        y: (frame.bar - height) / 2
    }
    Text {
        visible: frame.titled && frame.label.length > 0
        x: 72
        width: frame.width - 144
        y: (frame.bar - height) / 2
        text: frame.label
        align: Text.AlignHCenter
        elide: Text.ElideRight
        color: Look.muted
        font.size: 12
        Accessible.ignored: true
    }
    Rectangle {
        visible: frame.bordered
        y: frame.bar
        width: frame.width
        height: Math.max(Look.border, 1)
        fill: Look.base300
    }

    Item {
        id: body
        objectName: frame.objectName.length > 0 ? frame.objectName + "-body" : ""
        x: frame.inset
        y: frame.bar + Math.max(Look.border, 1)
        width: frame.width - 2 * frame.inset
        height: frame.height - y - frame.inset
        clip: true
    }
}
