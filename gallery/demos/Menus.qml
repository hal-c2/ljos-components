import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias menu: options
    property bool wrapLines: true
    property bool minimap: false

    Button {
        id: trigger
        text: t`Options`
        variant: "outline"
        iconName: "chevron-down"
        onClicked: options.popup(trigger, 0, trigger.height + 4)
    }

    DropdownMenu {
        id: options
        title: t`Options`
        DropdownItem { text: t`New file`; iconName: "file"; shortcut: "Ctrl+N" }
        DropdownItem { text: t`Copy link`; iconName: "copy"; shortcut: "Ctrl+Shift+C" }
        DropdownItem { text: t`Rename`; iconName: "pencil"; shortcut: "F2" }
        DropdownSeparator {}
        DropdownItem { text: t`Wrap lines`; checkable: true; checked: demo.wrapLines; onToggled: demo.wrapLines = checked }
        DropdownItem { text: t`Show minimap`; checkable: true; checked: demo.minimap; onToggled: demo.minimap = checked }
        DropdownSeparator {}
        DropdownItem { text: t`Settings`; iconName: "settings"; shortcut: "Ctrl+," }
        DropdownItem { text: t`Delete`; iconName: "trash"; destructive: true; shortcut: "Del" }
    }
}
