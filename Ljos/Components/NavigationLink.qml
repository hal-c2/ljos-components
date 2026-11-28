// A link in a NavigationItem's panel: its title and a line about where it
// leads. shadcn's navigation menu list item.
//
//     NavigationLink { text: t`Installation`; description: t`How to add it to an app.`; onClicked: … }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls as C
import Ljos.Layout

C.AbstractButton {
    id: link

    // A line about where it leads.
    property string description: ""
    // A Lucide icon's name, drawn before the text.
    property string iconName: ""
    readonly property bool inNavigationLink: true

    hoverEnabled: true
    focusPolicy: FocusPolicy.Strong
    implicitWidth: 240
    implicitHeight: lines.implicitHeight + 20

    Accessible.role: Accessible.Link
    Accessible.name: text
    Accessible.description: description

    background: Rectangle {
        radius: Look.radiusField
        fill: link.pressed ? Look.mix(Look.base100, Look.baseContent, 0.1)
            : link.hovered || link.visualFocus ? Look.mix(Look.base100, Look.baseContent, 0.06)
            : rgba(0, 0, 0, 0)
        Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent } }
        Rectangle {
            anchors.fill: parent
            radius: Look.radiusField
            fill: rgba(0, 0, 0, 0)
            border.width: 2
            border.color: Look.focusRing
            visible: link.visualFocus
        }
    }
    contentItem: Item {
        Row {
            x: 10
            y: 10
            spacing: 10
            Glyph {
                visible: link.iconName.length > 0
                name: link.iconName
                size: 18
                color: Look.baseContent
            }
            Column {
                id: lines
                width: link.width - 20 - (link.iconName.length > 0 ? 28 : 0)
                spacing: 2
                Text {
                    width: lines.width
                    text: link.text
                    color: Look.baseContent
                    font.size: 14
                    font.weight: Font.Medium
                    elide: Text.ElideRight
                    Accessible.ignored: true
                }
                Text {
                    visible: link.description.length > 0
                    width: lines.width
                    text: link.description
                    color: Look.muted
                    font.size: 13
                    wrap: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                    Accessible.ignored: true
                }
            }
        }
    }
}
