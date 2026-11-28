import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 24
    readonly property alias hero: welcome

    Hero {
        id: welcome
        width: demo.width
        minimumHeight: 320
        title: t`Hello there`
        description: t`Components you copy into your app and own: change them as it changes, and have them follow its theme.`
        actions: [Button { text: t`Get started`; color: "primary" }]
    }

    Hero {
        width: demo.width
        minimumHeight: 320
        title: t`Meet the team`
        description: t`Twelve people in four cities, making tools for apps that their users reshape while they run.`
        figure: url("portrait.png")
        figureAlt: t`A portrait`
        actions: [
            Button { text: t`Join us`; color: "primary" },
            Button { text: t`Read more`; variant: "ghost" }
        ]
    }

    Hero {
        width: demo.width
        minimumHeight: 280
        color: "primary"
        title: t`Ship on Friday`
        description: t`Everything a release needs, from the first commit to the store.`
        actions: [Button { text: t`Start a trial`; color: "neutral" }]
    }
}
