import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 20
    readonly property real stripWidth: Math.min(420, demo.width)

    Tabs {
        width: demo.stripWidth
        label: t`Settings`
        model: [t`Account`, t`Password`, t`Billing`]
    }
    Tabs {
        width: demo.stripWidth
        label: t`Settings, lifted`
        variant: "lift"
        model: [t`Account`, t`Password`, t`Billing`]
    }
    Tabs {
        label: t`Range`
        variant: "box"
        color: "primary"
        model: [t`Day`, t`Week`, t`Month`]
    }
    Tabs {
        width: demo.stripWidth
        label: t`With icons`
        color: "secondary"
        model: [t`Profile`, t`Calendar`, t`Shortcuts`]
        icons: ["user", "calendar", "command"]
    }
    Row {
        spacing: 16
        Tabs { label: t`Small`; variant: "box"; size: "sm"; model: ["XS", "S", "M"]; Layout.alignment: Align.VCenter }
        Tabs { label: t`Large`; variant: "box"; size: "lg"; model: ["L", "XL"]; Layout.alignment: Align.VCenter }
    }
}
