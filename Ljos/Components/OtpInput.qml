// A one-time code, typed into a row of boxes, as shadcn's input OTP. It is
// one text field under the boxes, so typing, pasting, Backspace and a
// screen reader see a single field named by `label`; only digits (or
// letters and digits, `letters`) are taken, up to `length`. The box the
// next character goes into has the focus ring. A character pops into its
// box; with reduced motion it only fades in. `completed` says the code is
// whole.
//
//     OtpInput { label: t`Code`; length: 6; groups: [3, 3]; onCompleted: (code: string) => verify(code) }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Item {
    id: otp

    property string label: ""
    property string hint: ""
    property int length: 6
    // How the boxes are split, a dash between the groups; one group if
    // empty.
    property list<int> groups: []
    // Letters as well as digits.
    property bool letters: false
    // The characters hidden, as dots.
    property bool secret: false
    property alias text: field.text
    property L.Size size: "md"
    property L.Color color: "base"
    readonly property alias field: field
    signal completed(code: string)

    readonly property real box: L.fieldHeight(size)
    readonly property list<int> parts: groups.length > 0 ? groups : [length]
    readonly property real gap: L.padding(size)

    implicitWidth: boxes.implicitWidth
    implicitHeight: box
    opacity: enabled ? 1 : 0.5

    // Typing goes here; the boxes below only show it.
    TextField {
        id: field
        anchors.fill: parent
        maximumLength: otp.length
        validator: RegularExpressionValidator { regularExpression: otp.letters ? /[0-9A-Za-z]*/ : /[0-9]*/ }
        inputMethodHints: otp.letters ? InputMethodHint.ImhNoPredictiveText : InputMethodHint.ImhDigitsOnly
        color: rgba(0, 0, 0, 0)
        selectionColor: rgba(0, 0, 0, 0)
        selectedTextColor: rgba(0, 0, 0, 0)
        cursorVisible: false
        background: Item {}
        enabled: otp.enabled
        onTextChanged: if (text.length === otp.length) otp.completed(text)

        Accessible.name: otp.label
        Accessible.description: otp.hint.length > 0 ? otp.hint : t`${otp.length} characters`
    }

    Row {
        id: boxes
        spacing: 4
        Repeater {
            model: otp.parts
            Row {
                id: part
                required property int modelData
                required property int index
                readonly property int start: otp.parts.slice(0, index).reduce((a: number, b: number) => a + b, 0)
                spacing: 4
                Text {
                    visible: part.index > 0
                    width: otp.gap * 2
                    align: Text.AlignHCenter
                    text: "–"
                    color: Look.muted
                    font.size: L.fontSize(otp.size) + 2
                    Layout.alignment: Align.VCenter
                    Accessible.ignored: true
                }
                Repeater {
                    model: part.modelData
                    Rectangle {
                        required property int index
                        id: cell
                        readonly property int at: part.start + index
                        readonly property string char: field.text.charAt(at)
                        readonly property bool filled: char.length > 0
                        readonly property bool next: field.activeFocus
                            && (at === field.text.length || (at === otp.length - 1 && field.text.length === otp.length))
                        // How far the character has popped in and shown.
                        readonly property real pop: mark.scale
                        readonly property real shown: mark.opacity

                        objectName: otp.objectName.length > 0 ? `${otp.objectName}-${at}` : ""
                        width: otp.box
                        height: otp.box
                        radius: Look.radiusField
                        fill: Look.base100
                        border.width: next ? 2 : Math.max(Look.border, 1)
                        border.color: next ? (otp.color === "base" ? Look.focusRing : Look.ink(otp.color, 3))
                            : Look.mix(Look.base300, Look.baseContent, 0.25)
                        Behavior on border.color { ColorAnimation { duration: Motion.enterSmallFrequent } }

                        Text {
                            id: mark
                            anchors.centerIn: parent
                            text: otp.secret ? "•" : cell.char.toUpperCase()
                            color: Look.baseContent
                            font.size: L.fontSize(otp.size) + 2
                            font.weight: Font.DemiBold
                            Accessible.ignored: true
                            opacity: cell.filled ? 1 : 0
                            scale: cell.filled || Motion.reduced ? 1 : 0.5
                            Behavior on opacity { NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic } }
                            Behavior on scale {
                                enabled: !Motion.reduced
                                NumberAnimation { duration: Motion.enterSmall; easing.type: Easing.OutCubic }
                            }
                        }
                    }
                }
            }
        }
    }
}
