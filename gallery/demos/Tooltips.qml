import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    topPadding: 40
    bottomPadding: 40
    readonly property alias first: copy
    readonly property alias second: save
    readonly property alias third: archive

    Button {
        id: copy
        text: t`Copy`
        iconName: "copy"
        square: true
        variant: "outline"
        Tooltip { text: t`Copy the link`; delay: 0 }
    }
    Button {
        id: save
        text: t`Save`
        variant: "outline"
        Tooltip { text: t`Save the file (Ctrl+S)`; side: "bottom"; color: "primary" }
    }
    Button {
        id: archive
        text: t`Archive`
        variant: "outline"
        Tooltip { text: t`Moves it out of the list; nothing is lost`; side: "right"; color: "info" }
    }
    Button {
        text: t`Delete`
        color: "error"
        variant: "soft"
        Tooltip { text: t`Cannot be undone`; color: "error" }
    }
}
