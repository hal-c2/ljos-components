// A bar across the top of a page: a title and what goes with it at the
// start, links in the centre, actions at the end. daisyUI's navbar
// (navbar-start, navbar-center, navbar-end), and the bar shadcn builds its
// site headers from.
//
// The centre gives way first: where the three do not fit side by side,
// it is hidden and the start and end keep their places (put a Menu or a
// Sidebar's toggle at the start for a phone). On a coloured bar, give the
// buttons in it the bar's colour: `ink` is the colour read on it.
//
//     Navbar {
//         title: t`Acme`
//         center: [Button { text: t`Docs`; variant: "ghost" }]
//         end: [Button { text: t`Sign in`; color: "primary" }]
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "look.ts" as L

Rectangle {
    id: bar

    // The name of the site or app, drawn first at the start.
    property string title: ""
    // What a screen reader calls the bar.
    property string label: title
    // `base` is the page's own ground with a line under it; any other
    // colour fills the bar with it.
    property L.Color color: "base"
    property alias start: startRow.data
    property alias center: centerRow.data
    property alias end: endRow.data

    readonly property bool plain: color === "base"
    readonly property color ground: plain ? Look.base100 : Look.fill(color)
    readonly property color ink: Look.content(color)
    // Whether the centre has room between the start and the end.
    readonly property bool centerShown: centerRow.children.length > 0
        && (width - centerRow.implicitWidth) / 2 >= lead.x + lead.width + pad
        && (width + centerRow.implicitWidth) / 2 <= endRow.x - pad
    readonly property real pad: width < 640 ? 8 : 16

    implicitWidth: 640
    implicitHeight: 64
    fill: ground

    Accessible.role: Accessible.ToolBar
    Accessible.name: label

    Rectangle {
        visible: bar.plain
        y: bar.height - height
        width: bar.width
        height: Math.max(Look.border, 1)
        fill: Look.base300
    }

    Row {
        id: lead
        x: bar.pad
        height: bar.height
        spacing: 8

        Row {
            id: startRow
            spacing: 4
            visible: children.length > 0
            Layout.alignment: Align.VCenter
        }
        Text {
            id: titleText
            visible: bar.title.length > 0
            text: bar.title
            color: bar.ink
            font.size: 18
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            Accessible.role: Accessible.Heading
            Accessible.name: text
            Layout.alignment: Align.VCenter
        }
    }

    Row {
        id: centerRow
        visible: bar.centerShown
        x: (bar.width - width) / 2
        anchors.verticalCenter: parent.verticalCenter
        spacing: 4
    }

    Row {
        id: endRow
        x: bar.width - width - bar.pad
        anchors.verticalCenter: parent.verticalCenter
        spacing: 8
        visible: children.length > 0
    }
}
