import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16

    Menu {
        width: 240
        label: t`Mail`
        MenuTitle { text: t`Mail` }
        MenuLink { text: t`Inbox`; iconName: "inbox"; current: true; trailing: "12" }
        MenuLink { text: t`Starred`; iconName: "star" }
        MenuLink { text: t`Drafts`; iconName: "file-text"; trailing: "3" }
        MenuGroup {
            text: t`Labels`
            iconName: "bookmark"
            expanded: true
            MenuLink { text: t`Work` }
            MenuLink { text: t`Family` }
        }
        MenuGroup {
            text: t`Archive`
            iconName: "folder"
            MenuLink { text: t`2025` }
            MenuLink { text: t`2024` }
        }
    }
    Menu {
        width: 200
        label: t`Account`
        boxed: false
        size: "sm"
        MenuTitle { text: t`Account` }
        MenuLink { text: t`Profile`; iconName: "user"; current: true; color: "primary" }
        MenuLink { text: t`Settings`; iconName: "settings" }
        MenuLink { text: t`Sign out`; iconName: "log-out" }
    }
    Menu {
        label: t`Compact`
        compact: true
        MenuLink { text: t`Home`; iconName: "house"; current: true }
        MenuLink { text: t`Search`; iconName: "search" }
        MenuLink { text: t`Settings`; iconName: "settings" }
    }
    Menu {
        label: t`Site`
        horizontal: true
        MenuLink { text: t`Docs`; current: true }
        MenuLink { text: t`Components` }
        MenuGroup {
            text: t`More`
            MenuLink { text: t`Blog` }
            MenuLink { text: t`Changelog` }
        }
    }
}
