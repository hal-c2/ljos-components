import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16

    FileInput { width: Math.min(320, demo.width); label: t`Resume`; nameFilters: [t`Documents (*.pdf *.odt)`]; hint: t`A PDF or an OpenDocument file` }
    FileInput { width: Math.min(320, demo.width); label: t`Photos`; multiple: true; color: "primary" }
    FileInput { width: Math.min(320, demo.width); label: t`Avatar`; size: "sm"; color: "secondary"; error: t`Choose a picture first.` }
    FileInput { width: Math.min(320, demo.width); label: t`Backup`; enabled: false }
}
