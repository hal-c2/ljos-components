import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

// Both restyle the whole gallery.
Flow {
    id: demo
    spacing: 16

    ThemeController { width: Math.min(280, demo.width) }
    ThemeController {
        width: Math.min(220, demo.width)
        label: t`A few themes`
        themes: ["light", "dark", "cupcake", "dracula"]
        size: "sm"
    }
    ThemeSwap { Layout.alignment: Align.VCenter; color: "primary"; size: "lg" }
}
