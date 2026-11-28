import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Rectangle {
    id: demo
    implicitHeight: 420
    radius: Look.radiusBox
    fill: Look.base100
    clip: true

    Sidebar {
        id: side
        height: demo.height
        label: t`Workspace`
        header: [
            Text {
                visible: side.expanded || side.mobile
                leftPadding: 8
                topPadding: 6
                bottomPadding: 6
                text: t`Acme Inc.`
                color: Look.baseContent
                font.size: 14
                font.weight: Font.DemiBold
            }
        ]
        Menu {
            label: t`Platform`
            MenuTitle { text: t`Platform` }
            MenuLink { text: t`Home`; iconName: "house"; current: true }
            MenuLink { text: t`Inbox`; iconName: "inbox"; trailing: "4" }
            MenuLink { text: t`Search`; iconName: "search" }
            MenuGroup {
                text: t`Projects`
                iconName: "folder"
                expanded: true
                MenuLink { text: t`Design` }
                MenuLink { text: t`Launch` }
            }
        }
        footer: [
            Menu {
                label: t`Account`
                MenuLink { text: t`Settings`; iconName: "settings" }
            }
        ]
    }

    Column {
        x: side.width
        width: demo.width - side.width
        Navbar {
            width: parent.width
            title: t`Home`
            start: [
                Button {
                    text: t`Toggle sidebar`
                    iconName: "panel-left"
                    square: true
                    variant: "ghost"
                    Accessible.expandable: true
                    Accessible.expanded: side.mobile ? side.sheetOpen : side.expanded
                    onClicked: side.toggle()
                }
            ]
        }
        Text {
            leftPadding: 16
            topPadding: 16
            width: parent.width
            text: t`The page beside the sidebar.`
            color: Look.muted
            font.size: 14
            wrap: Text.WordWrap
        }
    }

    // The frame, over what it holds.
    Rectangle {
        anchors.fill: parent
        radius: Look.radiusBox
        fill: rgba(0, 0, 0, 0)
        border.width: Look.border
        border.color: Look.base300
    }
}
