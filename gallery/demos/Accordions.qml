import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 24

    Accordion {
        width: Math.min(560, demo.width)
        open: [0]
        sections: [
            { title: t`Is it accessible?`, text: t`Yes. Each header is a button that says whether its section is open, and the arrow keys move between them.` },
            { title: t`Is it styled?`, text: t`It follows the theme: its lines, its words and the focus ring.` },
            { title: t`Is it animated?`, text: t`The section grows to fit. With reduced motion it is there at once and its words fade in.` },
        ]
    }
    Accordion {
        width: Math.min(560, demo.width)
        multiple: true
        size: "sm"
        sections: [
            { title: t`Several open at once`, text: t`This one keeps every section you open.` },
            { title: t`A second section`, text: t`Open it beside the first.` },
        ]
    }
}
