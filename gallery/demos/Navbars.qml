import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12

    Navbar {
        width: demo.width
        title: t`Acme`
        start: [Button { text: t`Menu`; iconName: "menu"; square: true; variant: "ghost" }]
        center: [
            Button { text: t`Docs`; variant: "ghost" },
            Button { text: t`Components`; variant: "ghost" },
            Button { text: t`Blog`; variant: "ghost" }
        ]
        end: [
            Button { text: t`Search`; iconName: "search"; square: true; variant: "ghost" },
            Button { text: t`Sign in`; color: "primary" }
        ]
    }
    Navbar {
        width: demo.width
        color: "neutral"
        title: t`Studio`
        end: [
            Button { text: t`Share`; color: "neutral" },
            Button { text: t`Settings`; iconName: "settings"; square: true; color: "neutral" }
        ]
    }
    Navbar {
        width: demo.width
        color: "primary"
        title: t`Orders`
        center: [
            Button { text: t`Open`; color: "primary" },
            Button { text: t`Shipped`; color: "primary" }
        ]
        end: [Button { text: t`New order`; iconName: "plus"; color: "secondary" }]
    }
}
