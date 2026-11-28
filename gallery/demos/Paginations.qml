import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 16

    Pagination {
        id: long
        pages: 20
        page: 7
        labels: demo.width > 520
        // A phone keeps the current page alone between the ends.
        siblings: demo.width > 420 ? 1 : 0
    }
    Pagination {
        pages: 5
        page: 2
        size: "sm"
        labels: false
    }
    Text {
        width: demo.width
        text: t`Page ${long.page} of ${long.pages}`
        color: Look.muted
        font.size: 13
        wrap: Text.WordWrap
    }
}
