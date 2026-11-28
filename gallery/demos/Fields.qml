import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 16
    readonly property real fieldWidth: Math.min(320, demo.width)

    Input { width: demo.fieldWidth; label: t`Name`; placeholder: "Ann Smith"; hint: t`As it appears on your card.` }
    Input {
        width: demo.fieldWidth
        label: t`Email`
        text: "ann@"
        error: text.indexOf(".") < 0 ? t`Enter a whole address.` : ""
    }
    Input { width: demo.fieldWidth; label: t`Password`; echoMode: TextInput.Password; size: "sm" }
    Textarea { width: demo.fieldWidth; label: t`Message`; hint: t`Plain text only.` }
}
