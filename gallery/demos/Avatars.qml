import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 20

    // A picture, and the initials where there is none.
    Flow {
        width: demo.width
        spacing: 16
        Avatar { name: t`Ada Lovelace`; source: url("portrait.png"); size: "xl" }
        Avatar { name: t`Ada Lovelace`; source: url("portrait.png"); size: "lg"; shape: "rounded" }
        Avatar { name: t`Ada Lovelace`; source: url("portrait.png"); size: "md"; shape: "square" }
        Avatar { name: t`Grace Hopper`; size: "lg"; color: "primary" }
        Avatar { name: t`Alan Turing`; size: "md"; color: "secondary"; shape: "rounded" }
        Avatar { name: t`Barbara Liskov`; size: "sm"; color: "accent" }
        Avatar { name: t`Edsger Dijkstra`; size: "xs" }
    }
    // A ring, and whether they are there.
    Row {
        spacing: 16
        Avatar { name: t`Ada Lovelace`; source: url("portrait.png"); size: "lg"; ring: "primary"; status: "online" }
        Avatar { name: t`Grace Hopper`; size: "lg"; color: "neutral"; status: "offline" }
        Avatar { name: t`Alan Turing`; size: "lg"; color: "info"; ring: "info"; status: "online" }
    }
    AvatarGroup {
        label: t`Team`
        max: 4
        names: [t`Ada Lovelace`, t`Grace Hopper`, t`Alan Turing`, t`Barbara Liskov`, t`Edsger Dijkstra`, t`Donald Knuth`]
        sources: [url("portrait.png"), "", "", url("portrait.png")]
        color: "primary"
    }
}
