import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 20
    readonly property real barWidth: Math.min(360, demo.width)
    property real level: 0.4

    Progress { width: demo.barWidth; value: 0.1; label: t`Base` }
    Progress { width: demo.barWidth; value: demo.level; color: "primary"; label: t`Uploading` }
    Progress { width: demo.barWidth; value: 0.7; color: "success"; label: t`Saved` }
    Progress { width: demo.barWidth; value: 0.9; color: "error"; thickness: 4; label: t`Disk` }
    Progress { width: demo.barWidth; indeterminate: true; color: "secondary"; label: t`Waiting` }
    Flow {
        width: demo.width
        spacing: 24
        RadialProgress { value: 0; label: t`None` }
        RadialProgress { value: 0.25; color: "primary"; label: t`A quarter` }
        RadialProgress { value: demo.level; color: "accent"; label: t`Uploading` }
        RadialProgress { value: 0.75; color: "success"; side: 96; thickness: 12; label: t`Three quarters` }
        RadialProgress { value: 1; color: "info"; side: 56; label: t`Done` }
    }
    // Steps the two bars that follow `level`, to see a value ease in (or
    // fade, with reduced motion).
    Row {
        spacing: 12
        Button { text: t`Less`; size: "sm"; onClicked: demo.level = Math.max(0, demo.level - 0.2) }
        Button { text: t`More`; size: "sm"; onClicked: demo.level = Math.min(1, demo.level + 0.2) }
    }
}
