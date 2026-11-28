import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias toaster: toasts

    // Shows one of each colour, for a picture of the stack.
    function all() {
        toasts.show(t`Event created`, t`Sunday, December 3 at 9:00`, "base", t`Undo`)
        toasts.show(t`Saved`, t`Your note is safe.`, "success")
        toasts.show(t`Not sent`, t`The server did not answer.`, "error", t`Retry`, 0)
    }

    Button {
        text: t`Show a notice`
        variant: "outline"
        onClicked: toasts.show(t`Event created`, t`Sunday, December 3 at 9:00`, "base", t`Undo`)
    }
    Button {
        text: t`Success`
        variant: "outline"
        onClicked: toasts.show(t`Saved`, t`Your note is safe.`, "success")
    }
    Button {
        text: t`Info`
        variant: "outline"
        onClicked: toasts.show(t`Update ready`, t`It installs when you restart.`, "info")
    }
    Button {
        text: t`Warning`
        variant: "outline"
        onClicked: toasts.show(t`Almost full`, t`Free 2 GB to keep syncing.`, "warning")
    }
    Button {
        text: t`Error`
        variant: "outline"
        onClicked: toasts.show(t`Not sent`, t`The server did not answer.`, "error", t`Retry`, 0)
    }

    Toaster { id: toasts }
}
