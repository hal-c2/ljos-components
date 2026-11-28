import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12

    Join {
        label: t`Pages`
        Button { text: "«" }
        Button { text: t`Page 1` }
        Button { text: t`Page 2`; color: "primary" }
        Button { text: "»" }
    }
    Join {
        label: t`Edit`
        Button { text: t`Copy`; iconName: "copy"; variant: "outline" }
        Button { text: t`Link`; iconName: "link"; variant: "outline" }
        Button { text: t`Delete`; iconName: "trash"; variant: "outline"; color: "error" }
    }
    Row {
        spacing: 16
        Join {
            label: t`Order`
            vertical: true
            Button { text: t`Up`; iconName: "arrow-up"; square: true; variant: "outline" }
            Button { text: t`Down`; iconName: "arrow-down"; square: true; variant: "outline" }
        }
        Join {
            label: t`Marks`
            Toggle { text: t`Star`; iconName: "star"; variant: "outline"; square: true; checked: true }
            Toggle { text: t`Pin`; iconName: "pin"; variant: "outline"; square: true }
            Toggle { text: t`Lock`; iconName: "lock"; variant: "outline"; square: true }
        }
    }
}
