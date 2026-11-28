import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12

    ToggleGroup { label: t`View`; model: [t`Day`, t`Week`, t`Month`]; currentIndex: 1 }
    ToggleGroup {
        label: t`Marks`
        model: [t`Favourite`, t`Bookmark`, t`Pin`, t`Lock`]
        icons: ["star", "bookmark", "pin", "lock"]
        multiple: true
        square: true
    }
    ToggleGroup {
        label: t`Theme`
        model: [t`Light`, t`Dark`]
        icons: ["sun", "moon"]
        variant: "ghost"
        color: "primary"
        currentIndex: 0
    }
    ToggleGroup { label: t`Size`; model: ["S", "M", "L"]; size: "sm"; currentIndex: 2 }
}
