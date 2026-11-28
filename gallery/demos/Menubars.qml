import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias bar: editor
    property bool wrapLines: true
    property bool statusBar: true

    Menubar {
        id: editor
        label: t`Editor`
        MenubarMenu {
            title: t`File`
            DropdownItem { text: t`New file`; iconName: "file"; shortcut: "Ctrl+N" }
            DropdownItem { text: t`Open…`; iconName: "folder-open"; shortcut: "Ctrl+O" }
            DropdownItem { text: t`Save`; shortcut: "Ctrl+S" }
            DropdownSeparator {}
            DropdownItem { text: t`Close window`; shortcut: "Ctrl+W" }
        }
        MenubarMenu {
            title: t`Edit`
            DropdownItem { text: t`Undo`; shortcut: "Ctrl+Z" }
            DropdownItem { text: t`Redo`; shortcut: "Ctrl+Shift+Z" }
            DropdownSeparator {}
            DropdownItem { text: t`Cut`; shortcut: "Ctrl+X" }
            DropdownItem { text: t`Copy`; iconName: "copy"; shortcut: "Ctrl+C" }
            DropdownItem { text: t`Paste`; shortcut: "Ctrl+V" }
        }
        MenubarMenu {
            title: t`View`
            DropdownItem { text: t`Wrap lines`; checkable: true; checked: demo.wrapLines; onToggled: demo.wrapLines = checked }
            DropdownItem { text: t`Status bar`; checkable: true; checked: demo.statusBar; onToggled: demo.statusBar = checked }
            DropdownSeparator {}
            DropdownItem { text: t`Zoom in`; shortcut: "Ctrl+=" }
            DropdownItem { text: t`Zoom out`; shortcut: "Ctrl+-" }
        }
        MenubarMenu {
            title: t`Help`
            DropdownItem { text: t`Documentation` }
            DropdownItem { text: t`About`; iconName: "info" }
        }
    }
}
