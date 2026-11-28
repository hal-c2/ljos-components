// A key of the keyboard, as daisyUI's and shadcn's kbd: its name in a
// small raised cap, at one of five sizes. A row of them with "+" between
// is a chord (`keys`). A screen reader reads the keys as text.
//
//     Kbd { text: "Esc" }
//     Kbd { keys: ["Ctrl", "K"]; size: "sm" }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "look.ts" as L

Row {
    id: kbd

    // One key's name, or several pressed together.
    property string text: ""
    property list<string> keys: []
    property L.Size size: "md"

    readonly property list<string> shown: keys.length > 0 ? keys : [text]
    readonly property real cap: L.badgeHeight(size)

    spacing: 4
    Accessible.role: Accessible.StaticText
    Accessible.name: shown.join("+")

    Repeater {
        model: kbd.shown
        Row {
            required property string modelData
            required property int index
            spacing: 4
            Text {
                visible: index > 0
                text: "+"
                color: Look.muted
                font.size: L.fontSize(kbd.size) - 1
                Layout.alignment: Align.VCenter
                Accessible.ignored: true
            }
            // The cap: its lower edge thicker, so it stands on the page.
            Rectangle {
                id: cap
                objectName: kbd.objectName.length > 0 ? `${kbd.objectName}-${index}` : ""
                implicitHeight: kbd.cap
                implicitWidth: Math.max(kbd.cap, name.implicitWidth + kbd.cap * 0.6)
                radius: Look.radiusSelector
                fill: Look.base200
                border.width: Math.max(Look.border, 1)
                border.color: Look.mix(Look.base300, Look.baseContent, 0.2)
                Layout.alignment: Align.VCenter
                Rectangle {
                    x: cap.radius / 2
                    y: cap.height - height
                    width: cap.width - cap.radius
                    height: 2
                    fill: Look.mix(Look.base300, Look.baseContent, 0.2)
                }
                Text {
                    id: name
                    anchors.centerIn: parent
                    text: modelData
                    color: Look.baseContent
                    font.size: L.fontSize(kbd.size) - 1
                    font.weight: Font.Medium
                    font.family: "monospace"
                    Accessible.ignored: true
                }
            }
        }
    }
}
