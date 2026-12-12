import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
Flow {
    id: demo
    spacing: 16
    readonly property real cardWidth: Math.min(320, demo.width)

    Card {
        width: demo.cardWidth
        title: t`Storage`
        description: t`3.2 GB of 5 GB used.`
        actions: [
            Button { text: t`Later`; variant: "ghost"; size: "sm" },
            Button { text: t`Upgrade`; color: "primary"; size: "sm" }
        ]
    }
    Card {
        width: demo.cardWidth
        bordered: true
        title: t`Invite`
        description: t`They get edit access to this space.`
        Input { width: parent.width; label: t`Email`; placeholder: "ann@example.com" }
        actions: [Button { text: t`Send`; color: "primary"; size: "sm" }]
    }
    Card {
        width: demo.cardWidth
        dashed: true
        title: t`New project`
        description: t`Start from a template or an empty page.`
        actions: [Button { text: t`Create`; variant: "dash"; color: "primary"; size: "sm" }]
    }
}
