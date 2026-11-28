import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property real groupWidth: Math.min(240, demo.width)

    RadioGroup {
        width: demo.groupWidth
        label: t`Billing`
        model: [t`Monthly`, t`Yearly`, t`Once`]
        currentIndex: 1
        color: "primary"
        hint: t`Yearly saves two months.`
    }
    RadioGroup {
        width: demo.groupWidth
        label: t`Delivery`
        model: [t`Standard`, t`Express`]
        error: currentIndex < 0 ? t`Choose a way.` : ""
        color: "secondary"
    }
    RadioGroup {
        width: Math.min(360, demo.width)
        label: t`Size`
        model: ["XS", "S", "M", "L", "XL"]
        currentIndex: 2
        horizontal: true
        size: "sm"
        color: "accent"
    }
}
