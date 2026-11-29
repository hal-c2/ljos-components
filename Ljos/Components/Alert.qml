// A message about the page: what happened, what to do. An `error` or a
// `warning` alert is read out as it appears (an alert); `info` and
// `success` ones are text a reader comes to.
//
//     Alert { color: "warning"; title: t`Low space`; text: t`Free 2 GB to keep syncing.` }
import Ljos.Ui
import Ljos.Core
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L

Rectangle {
    id: alert

    property string title: ""
    property string text: ""
    // `base`, `info`, `success`, `warning` or `error`.
    property L.Color color: "base"
    // Alerts take `solid`, `soft`, `outline` and `dash`.
    property L.Variant variant: "soft"
    // The icon before the text; each colour has its own unless set.
    property string iconName: color === "info" ? "info"
        : color === "success" ? "circle-check"
        : color === "warning" ? "triangle-alert"
        : color === "error" ? "circle-x"
        : "info"
    default property alias actions: actionRow.data

    readonly property bool urgent: color === "error" || color === "warning"
    readonly property color ink: variant === "solid" ? Look.content(color) : Look.baseContent
    readonly property color mark: variant === "solid" ? Look.content(color) : Look.ink(color, 3)

    implicitWidth: 480
    implicitHeight: Math.max(row.height, 24) + 32
    radius: Look.radiusBox
    fill: variant === "solid" ? Look.fill(color)
        : variant === "outline" || variant === "dash" ? rgba(0, 0, 0, 0)
        : Look.soft(color)
    border.width: variant === "dash" ? Math.max(Look.border, 1) : Look.border
    border.color: variant === "solid" ? Look.fill(color) : Look.mix(Look.base300, Look.fill(color), 0.5)
    border.dash: variant === "dash" ? L.dashes : L.solidLine

    Accessible.role: urgent ? Accessible.AlertMessage : Accessible.StaticText
    Accessible.name: title.length > 0 ? title + ". " + text : text

    Row {
        id: row
        x: 16
        y: 16
        width: alert.width - 32
        spacing: 12

        Glyph {
            name: alert.iconName
            size: 20
            color: alert.mark
            Accessible.ignored: true
        }
        Column {
            width: row.width - 32 - (actionRow.visible ? actionRow.width + 12 : 0)
            spacing: 4
            Text {
                visible: alert.title.length > 0
                width: parent.width
                text: alert.title
                color: alert.ink
                font.size: 14
                font.weight: Font.DemiBold
                wrap: Text.WordWrap
            }
            Text {
                visible: alert.text.length > 0
                width: parent.width
                text: alert.text
                color: alert.ink
                font.size: 14
                wrap: Text.WordWrap
            }
        }
        Row {
            id: actionRow
            spacing: 8
            visible: children.length > 0
            Layout.alignment: Align.VCenter
        }
    }
}
