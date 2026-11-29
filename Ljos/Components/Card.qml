// A box that holds one thing: a title, a description, what it is about,
// and its actions along the bottom. Put any items in it; they are laid
// out in a column between the head and the actions.
//
//     Card {
//         title: t`Storage`
//         description: t`3.2 GB of 5 GB used`
//         Progress { value: 0.64 }
//         actions: [Button { text: t`Upgrade`; color: "primary" }]
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "look.ts" as L

Rectangle {
    id: card

    property string title: ""
    property string description: ""
    // `md` pads 24 px; `sm` 16 for dense lists, `lg` 32.
    property L.Size size: "md"
    // A border and no shadow (daisyUI's `card-border`), or the look's
    // depth: a shadow under a raised card.
    property bool bordered: true
    // The border in dashes (daisyUI's `card-dash`): a place to drop
    // something, or a card not made yet.
    property bool dashed: false
    default property alias content: body.data
    property alias actions: actionRow.data

    readonly property real pad: [12, 16, 24, 32, 40][L.sizes.indexOf(size)] ?? 24

    implicitWidth: 320
    implicitHeight: column.height + 2 * pad
    radius: Look.radiusBox
    fill: Look.base100
    border.width: dashed ? Math.max(Look.border, 1) : bordered ? Look.border : 0
    border.color: Look.base300
    border.dash: dashed ? L.dashes : L.solidLine

    Accessible.role: Accessible.Grouping
    Accessible.name: title

    // daisyUI's depth: a soft shadow, drawn as a darker plate below.
    Rectangle {
        visible: !card.bordered && Look.depth > 0
        z: -1
        x: 0
        y: 2
        width: card.width
        height: card.height
        radius: card.radius
        fill: rgba(0, 0, 0, Look.dark ? 0.5 : 0.12)
    }

    Column {
        id: column
        x: card.pad
        y: card.pad
        width: card.width - 2 * card.pad
        spacing: card.pad / 2

        Text {
            visible: card.title.length > 0
            width: parent.width
            text: card.title
            color: Look.baseContent
            font.size: 18
            font.weight: Font.DemiBold
            wrap: Text.WordWrap
            Accessible.role: Accessible.Heading
        }
        Text {
            visible: card.description.length > 0
            width: parent.width
            text: card.description
            color: Look.muted
            font.size: 14
            wrap: Text.WordWrap
        }
        Column {
            id: body
            width: parent.width
            spacing: card.pad / 2
            visible: children.length > 0
        }
        Row {
            id: actionRow
            spacing: 8
            visible: children.length > 0
            Layout.alignment: Align.Right
        }
    }
}
