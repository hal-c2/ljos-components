import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16

    InputGroup { width: Math.min(300, demo.width); label: t`Search`; startIcon: "search"; placeholder: t`Find a file` }
    InputGroup { width: Math.min(300, demo.width); label: t`Site`; prefix: "https://"; suffix: ".com"; text: "ljos" }
    InputGroup {
        width: Math.min(300, demo.width)
        label: t`Link`
        startIcon: "link"
        text: "ljos.dev/components"
        color: "primary"
        Button { text: t`Copy`; iconName: "copy"; square: true; variant: "ghost"; size: "sm" }
    }
    InputGroup { width: Math.min(300, demo.width); label: t`Weight`; suffix: "kg"; text: "72"; hint: t`To the nearest kilo` }
    InputGroup { width: Math.min(300, demo.width); label: t`Email`; endIcon: "info"; text: "ann@"; error: t`An email has a domain.` }
}
