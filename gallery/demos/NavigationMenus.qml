import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias menu: site

    NavigationMenu {
        id: site
        label: t`Main`
        NavigationItem {
            title: t`Getting started`
            panelWidth: 420
            NavigationLink { text: t`Introduction`; description: t`What the kit is, and how an app owns the parts it copies in.` }
            NavigationLink { text: t`Installation`; description: t`Add a component and what it needs with one command.` }
            NavigationLink { text: t`Theming`; description: t`Colours, radii and borders from a named theme.` }
        }
        NavigationItem {
            title: t`Components`
            columns: 2
            panelWidth: 520
            NavigationLink { text: t`Alert`; description: t`A message the page wants read.` }
            NavigationLink { text: t`Dialog`; description: t`A window over the page that waits for an answer.` }
            NavigationLink { text: t`Progress`; description: t`How far along a task is.` }
            NavigationLink { text: t`Tabs`; description: t`Pages of one place, one shown at a time.` }
            NavigationLink { text: t`Tooltip`; description: t`A word about what the pointer is on.` }
            NavigationLink { text: t`Sheet`; description: t`A panel that slides in from an edge.` }
        }
        MenuLink { text: t`Docs` }
    }
}
