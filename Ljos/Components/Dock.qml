// A bar along the bottom of an app on a phone: a few places, each an icon
// over a short label, the one you are in marked by a line under its icon.
// daisyUI's dock.
//
// Built on TabBar, so a click or Space chooses a place, Tab reaches the
// bar, the arrow keys go along it and a screen reader reads a tab list of
// tabs. Put it at the bottom of the window; its places share its width.
// The line grows in under the place chosen; with reduced motion it does not
// grow, it fades in where it is.
//
//     Dock {
//         label: t`Main`
//         model: [t`Home`, t`Inbox`, t`Settings`]
//         icons: ["house", "inbox", "settings"]
//         onActivated: index => app.page = index
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import "look.ts" as L

TabBar {
    id: dock

    // What a screen reader calls the bar.
    property string label: ""
    property L.Size size: "md"
    // The colour of the current place's text and line; `base` is the
    // text's own.
    property L.Color color: "base"
    // The labels of the places, and the name of a glyph for each.
    property list<string> model: []
    property list<string> icons: []
    // The user chose the place at `index`.
    signal activated(index: int)

    // Whether the line grows in, or (with reduced motion) fades in.
    readonly property bool growing: !Motion.reduced
    readonly property int count: model.length
    // As daisyUI: 3.5rem at xs to 5.5rem at xl… scaled to this kit's steps.
    readonly property real barHeight: [48, 56, 64, 72, 80][["xs", "sm", "md", "lg", "xl"].indexOf(size)] ?? 64

    implicitWidth: 360
    implicitHeight: barHeight
    padding: 0
    spacing: 0

    Accessible.role: Accessible.PageTabList
    Accessible.name: label

    Repeater {
        model: dock.model
        DockItem {
            required property string modelData
            required property int index
            objectName: dock.objectName.length > 0 ? `${dock.objectName}-${index}` : ""
            text: modelData
            iconName: dock.icons[index] ?? ""
            size: dock.size
            color: dock.color
            growing: dock.growing
            width: dock.width / Math.max(dock.count, 1)
            height: dock.height
            onClicked: dock.activated(index)
        }
    }

    background: Rectangle {
        fill: Look.base100
        Rectangle {
            width: parent.width
            height: Math.max(Look.border, 1)
            fill: Look.base300
        }
    }
}
