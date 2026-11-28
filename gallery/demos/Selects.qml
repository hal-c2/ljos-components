import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16
    readonly property real fieldWidth: Math.min(280, demo.width)

    Select {
        width: demo.fieldWidth
        label: t`Country`
        model: [t`Iceland`, t`Norway`, t`Faroe Islands`, t`Greenland`]
        hint: t`Where the parcel goes.`
    }
    Select {
        width: demo.fieldWidth
        label: t`Plan`
        placeholder: t`Choose a plan`
        model: [t`Free`, t`Pro`, t`Team`]
        currentIndex: -1
        color: "primary"
        error: currentIndex < 0 ? t`A plan is needed.` : ""
    }
    Select { width: demo.fieldWidth; label: t`Size`; model: ["xs", "sm", "md", "lg", "xl"]; currentIndex: 1; size: "sm" }
    Select { width: demo.fieldWidth; label: t`Sort by`; model: [t`Newest`, t`Oldest`, t`Name`]; ghost: true }
    Select { width: demo.fieldWidth; label: t`Locked`; model: [t`Read only`]; enabled: false }
}
