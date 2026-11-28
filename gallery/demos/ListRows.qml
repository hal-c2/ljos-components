import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 24
    readonly property bool narrow: width < 640
    readonly property real half: narrow ? width : (width - 24) / 2

    Column {
        width: demo.half
        spacing: 12
        ListRow {
            width: parent.width
            variant: "outline"
            iconName: "lock"
            text: t`Two-factor sign-in`
            description: t`Ask for a code from your phone as well as the password.`
            actions: Button { text: t`Turn on`; size: "sm"; variant: "outline" }
        }
        ListRow {
            width: parent.width
            variant: "muted"
            iconName: "bell"
            text: t`Your profile was checked`
            description: t`Nothing to do.`
            actions: Glyph { name: "chevron-right"; size: 16; color: Look.muted }
        }
        ListRow {
            width: parent.width
            variant: "outline"
            size: "sm"
            interactive: false
            iconName: "file-text"
            text: t`report-2024.pdf`
            description: t`2.4 MB`
        }
    }
    ItemList {
        width: demo.half
        label: t`Team`
        ListRow {
            text: t`Ada Lovelace`; description: t`ada@example.com`
            Avatar { name: "Ada Lovelace"; size: "sm" }
            actions: Badge { text: t`Owner`; color: "primary"; variant: "soft" }
        }
        ListRow {
            text: t`Grace Hopper`; description: t`grace@example.com`
            Avatar { name: "Grace Hopper"; size: "sm"; color: "secondary" }
            actions: Button { text: t`Remove`; size: "sm"; variant: "ghost" }
        }
        ListRow {
            text: t`Linus Pauling`; description: t`linus@example.com`
            Avatar { name: "Linus Pauling"; size: "sm"; color: "accent" }
            actions: Button { text: t`Remove`; size: "sm"; variant: "ghost" }
        }
    }
}
