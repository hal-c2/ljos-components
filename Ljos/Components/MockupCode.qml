// A terminal or an editor drawn around lines of code, to show them on a
// page: three dots over the lines, each after its prompt or its number,
// and some lit. daisyUI's mockup-code.
//
// A screen reader reads it as one text, the lines without their prompts.
//
//     MockupCode {
//         prefix: "$"
//         code: "npm i daisyui\ninstalling...\nDone!"
//         highlights: [2]
//         highlightColor: "success"
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "look.ts" as L

Rectangle {
    id: frame

    // What a screen reader calls it.
    property string label: ""
    // The lines, one to a line of the string.
    property string code: ""
    // Drawn before every line: a prompt such as "$" or ">".
    property string prefix: ""
    // Each line numbered instead of prompted.
    property bool numbered: false
    // The indexes of the lines that are lit, from 0.
    property list<int> highlights: []
    property L.Color highlightColor: "warning"
    property L.Color color: "neutral"

    readonly property list<string> lines: code.length > 0 ? code.split("\n") : []
    readonly property color ground: Look.fill(color)
    readonly property color ink: Look.content(color)
    readonly property real gutter: numbered ? 16 + 9 * String(lines.length).length : prefix.length > 0 ? 16 + 9 * prefix.length : 0

    // Code is not wrapped: a line longer than it is wide is cut off.
    implicitWidth: 480
    clip: true
    implicitHeight: column.y + column.implicitHeight + 20
    radius: Look.radiusBox
    fill: ground

    Accessible.role: Accessible.Grouping
    Accessible.name: label
    Accessible.description: code

    Row {
        x: 20
        y: 18
        spacing: 8
        Accessible.ignored: true
        Repeater {
            model: 3
            Rectangle { width: 12; height: 12; radius: 6; fill: Look.mix(frame.ground, frame.ink, 0.3) }
        }
    }

    Column {
        id: column
        objectName: frame.objectName.length > 0 ? frame.objectName + "-lines" : ""
        y: 48
        width: frame.width
        Accessible.ignored: true

        Repeater {
            model: frame.lines
            Rectangle {
                id: line
                required property int index
                required property string modelData
                readonly property bool lit: frame.highlights.indexOf(index) >= 0
                objectName: frame.objectName.length > 0 ? frame.objectName + "-line-" + index : ""
                width: frame.width
                height: words.implicitHeight + 4
                fill: lit ? Look.fill(frame.highlightColor) : frame.ground

                Text {
                    x: 20
                    width: frame.gutter
                    y: 2
                    visible: frame.gutter > 0
                    text: frame.numbered ? String(line.index + 1) : frame.prefix
                    elide: Text.ElideRight
                    color: line.lit ? Look.content(frame.highlightColor) : Look.mix(frame.ground, frame.ink, 0.5)
                    font.family: "monospace"
                    font.size: 14
                }
                Text {
                    id: words
                    x: 20 + frame.gutter
                    y: 2
                    text: line.modelData
                    color: line.lit ? Look.content(frame.highlightColor) : frame.ink
                    font.family: "monospace"
                    font.size: 14
                }
            }
        }
    }
}
