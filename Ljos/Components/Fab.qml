// A floating action button, as daisyUI's FAB: one round button, usually
// in a corner of the window, that opens the actions above it, each a
// round button with its name beside it. A click on an action runs it and
// closes them; Escape, a press outside or the button again closes them
// too, and the keyboard goes back to the button.
//
// The actions rise a little and fade in, the nearest first; with reduced
// motion they only fade in. Built on Ljos.Controls' Popover (named C
// here), which a screen reader meets as a dialog named by `text`.
//
//     Fab { text: t`Create`; model: [t`Photo`, t`Note`]; icons: ["image", "pencil"]; onActivated: (i: int) => make(i) }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls as C
import Ljos.Layout
import "look.ts" as L

Item {
    id: fab

    // What the button is called; a screen reader reads it.
    property string text: t`Actions`
    property string iconName: "plus"
    // The mark the button shows while the actions are open.
    property string closeIcon: "x"
    property list<string> model: []
    property list<string> icons: []
    // Show each action's name beside it.
    property bool labelled: true
    property L.Color color: "primary"
    property L.Size size: "lg"
    // An action was clicked.
    signal activated(index: int)

    readonly property bool opened: actions.visible
    // Whether the actions rise as they come: not with reduced motion.
    readonly property bool rising: !Motion.reduced
    readonly property real rise: Motion.reduced ? 0 : 12

    function open(): void { actions.open() }
    function close(): void { actions.close() }

    implicitWidth: main.implicitWidth
    implicitHeight: main.implicitHeight

    Button {
        id: main
        objectName: fab.objectName.length > 0 ? `${fab.objectName}-button` : ""
        text: fab.text
        iconName: fab.opened ? fab.closeIcon : fab.iconName
        color: fab.color
        size: fab.size
        circle: true
        onClicked: fab.opened ? actions.close() : actions.open()

        C.Popover {
            id: actions
            objectName: fab.objectName.length > 0 ? `${fab.objectName}-actions` : ""
            edge: Edge.Top
            gap: 8
            padding: 0
            topPadding: 0
            bottomPadding: 0
            // The button is at the window's edge: the actions keep to its
            // right side and stand over it.
            x: main.width - width
            Accessible.name: fab.text

            enter: Transition {
                NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Motion.enterSmall; easing.type: Easing.OutCubic }
            }
            background: Item {}

            contentItem: Column {
                id: stack
                spacing: 8

                Repeater {
                    model: fab.model
                    Item {
                        id: slot
                        required property string modelData
                        required property int index
                        // Nearest the button first: the last row.
                        readonly property int from: fab.model.length - 1 - index
                        objectName: fab.objectName.length > 0 ? `${fab.objectName}-${index}` : ""
                        // How far it still has to rise, and how far it has faded in.
                        readonly property real lift: line.y
                        readonly property real shown: line.opacity
                        width: line.width
                        height: line.height
                        x: stack.width - width

                        Row {
                            id: line
                            spacing: 8
                            y: actions.visible ? 0 : fab.rise
                            opacity: actions.visible ? 1 : 0
                            Behavior on y {
                                enabled: !Motion.reduced
                                NumberAnimation { duration: Motion.enterSmall + slot.from * 40; easing.type: Easing.OutCubic }
                            }
                            Behavior on opacity {
                                NumberAnimation { duration: Motion.enterSmall + slot.from * 40; easing.type: Easing.OutCubic }
                            }

                            Rectangle {
                                visible: fab.labelled
                                Layout.alignment: Align.VCenter
                                width: name.implicitWidth + 16
                                height: name.implicitHeight + 8
                                radius: Look.radiusField
                                fill: Look.base100
                                border.width: Look.border
                                border.color: Look.base300
                                Accessible.ignored: true
                                Text {
                                    id: name
                                    anchors.centerIn: parent
                                    text: slot.modelData
                                    color: Look.baseContent
                                    font.size: 13
                                    Accessible.ignored: true
                                }
                            }
                            // Over whatever the window shows: an outline on
                            // the page's own ground.
                            Button {
                                objectName: fab.objectName.length > 0 ? `${fab.objectName}-${slot.index}-button` : ""
                                Layout.alignment: Align.VCenter
                                variant: "outline"
                                text: slot.modelData
                                iconName: fab.icons[slot.index] ?? ""
                                size: fab.size === "lg" || fab.size === "xl" ? "md" : fab.size
                                circle: true
                                Rectangle {
                                    z: -1
                                    anchors.fill: parent
                                    radius: height / 2
                                    fill: Look.base100
                                }
                                onClicked: {
                                    actions.close()
                                    fab.activated(slot.index)
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
