// A browser window drawn around what is put in it, to show a web page on
// a page: three dots and an address over its content. daisyUI's
// mockup-browser.
//
// What it holds is live: it takes clicks and the focus as anywhere else.
//
//     MockupBrowser {
//         address: "https://ljos.dev"
//         width: 480; height: 300
//         Text { anchors.centerIn: parent; text: t`Hello!` }
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout

Rectangle {
    id: frame

    // What a screen reader calls it; the address by default.
    property string label: address
    // The address shown in its bar.
    property string address: ""
    default property alias content: body.data
    property bool bordered: true

    readonly property real bar: 48
    readonly property real inset: Math.ceil(radius * 0.3)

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
    Rectangle {
        id: pill
        objectName: frame.objectName.length > 0 ? frame.objectName + "-address" : ""
        x: 72
        y: (frame.bar - height) / 2
        width: Math.max(0, Math.min(frame.width - 144, 480))
        height: 28
        radius: Look.radiusField
        fill: frame.bordered ? Look.base200 : Look.base100
        visible: frame.address.length > 0 && width > 40
        Accessible.role: Accessible.StaticText
        Accessible.name: frame.address

        Text {
            x: 12
            width: pill.width - 24
            y: (pill.height - height) / 2
            text: frame.address
            elide: Text.ElideRight
            color: Look.muted
            font.size: 12
            Accessible.ignored: true
        }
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
