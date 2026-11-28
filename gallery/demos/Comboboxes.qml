import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12
    // Open from the start, for a picture of it.
    property bool shown: false

    Flow {
        width: demo.width
        spacing: 16
        Combobox {
            id: framework
            label: t`Framework`
            placeholderText: t`Search frameworks…`
            options: [
                { value: "solid", label: "SolidJS" },
                { value: "svelte", label: "SvelteKit" },
                { value: "next", label: "Next.js" },
                { value: "nuxt", label: "Nuxt" },
                { value: "remix", label: "Remix" },
                { value: "astro", label: "Astro" },
            ]
        }
        Combobox {
            label: t`Language`
            size: "sm"
            value: "ts"
            options: [
                { value: "ts", label: "TypeScript" },
                { value: "rust", label: "Rust" },
                { value: "elixir", label: "Elixir" },
            ]
        }
    }
    Text {
        text: framework.value.length > 0 ? t`Picked ${framework.chosenLabel}` : t`Nothing picked yet.`
        color: Look.muted
        font.size: 14
    }
    // A moment after loading, as `ljos render` sizes the overlay after
    // Component.onCompleted (reported upstream).
    Timer {
        interval: 50
        running: demo.shown
        onTriggered: {
            framework.forceActiveFocus()
            framework.query = "s"
            framework.text = "s"
            framework.value = "svelte"
            framework.show()
        }
    }
}
