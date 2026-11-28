import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12

    Filter { label: t`Platform`; model: [t`Linux`, t`macOS`, t`Windows`, t`Android`] }
    Filter { label: t`Framework`; model: [t`Svelte`, t`Vue`, t`React`]; currentIndex: 1; color: "secondary" }
    Filter {
        label: t`Marks`
        model: [t`Starred`, t`Pinned`, t`Locked`]
        icons: ["star", "pin", "lock"]
        size: "sm"
        color: "accent"
    }
}
