// One component's part of the gallery: its name as a heading, a line on
// what it is for, and its demo below.
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../components"

Column {
    id: section
    property string title: ""
    property string summary: ""
    default property alias demo: body.data

    spacing: 12
    Accessible.role: Accessible.Grouping
    Accessible.name: title

    Text {
        text: section.title
        color: Look.baseContent
        font.size: 20
        font.weight: Font.DemiBold
        Accessible.role: Accessible.Heading
        Accessible.name: section.title
    }
    Text {
        visible: section.summary.length > 0
        width: section.width
        text: section.summary
        color: Look.muted
        font.size: 14
        wrap: Text.WordWrap
    }
    Column {
        id: body
        width: section.width
        spacing: 12
    }
}
