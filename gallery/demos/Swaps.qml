import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16

    Swap { text: t`Dark mode`; iconOff: "sun"; iconOn: "moon"; size: "lg" }
    Swap { text: t`Menu`; iconOff: "menu"; iconOn: "x"; effect: "flip"; size: "lg" }
    Swap { text: t`Play`; iconOff: "play"; iconOn: "pause"; effect: "fade"; size: "lg"; checked: true }
    Swap { text: t`Online`; textOff: t`OFF`; textOn: t`ON`; color: "success"; effect: "flip" }
    Swap { text: t`Lock`; iconOff: "lock"; iconOn: "zap"; color: "warning" }
}
