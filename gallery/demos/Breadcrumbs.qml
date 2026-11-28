import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 16
    property int went: -1

    Breadcrumb {
        width: demo.width
        items: [t`Home`, t`Documents`, t`Add document`]
        onActivated: (index: int) => demo.went = index
    }
    Breadcrumb {
        width: demo.width
        items: [t`Home`, t`Projects`, t`Ljós`, t`Components`, t`Navigation`, t`Breadcrumb`]
        maxItems: 4
        onActivated: (index: int) => demo.went = index
    }
    Breadcrumb {
        width: demo.width
        size: "sm"
        items: [t`Settings`, t`Account`, t`Security`]
    }
    Text {
        width: demo.width
        text: demo.went < 0 ? t`Click a link; the ellipsis opens the folded middle.` : t`Went to step ${demo.went + 1}`
        color: Look.muted
        font.size: 13
        wrap: Text.WordWrap
    }
}
