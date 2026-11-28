import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 16
    readonly property bool narrow: width < 640

    Stats {
        label: t`This month`
        vertical: demo.narrow
        Stat { title: t`Downloads`; value: "31K"; description: t`Jan 1st – Feb 1st`; iconName: "download"; color: "primary" }
        Stat { title: t`New users`; value: "4,200"; description: t`+400 (22%)`; trend: true; color: "success"; iconName: "user" }
        Stat { title: t`New registers`; value: "1,200"; description: t`-90 (14%)`; trend: true; color: "error"; iconName: "zap" }
    }
    Stats {
        label: t`Account`
        vertical: demo.narrow
        Stat {
            title: t`Account balance`
            value: "$89,400"
            size: "lg"
            Button { text: t`Add funds`; size: "sm"; color: "success" }
            Button { text: t`Withdraw`; size: "sm"; variant: "outline" }
        }
        Stat { title: t`Current plan`; value: t`Pro`; description: t`Renews on March 3rd`; color: "secondary" }
    }
}
