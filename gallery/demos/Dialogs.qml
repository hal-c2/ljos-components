import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 8
    readonly property alias dialog: edit
    readonly property alias alertDialog: confirm

    Button { text: t`Edit profile`; variant: "outline"; onClicked: edit.open() }
    Button { text: t`Delete project`; color: "error"; variant: "soft"; onClicked: confirm.open() }

    Dialog {
        id: edit
        title: t`Edit profile`
        description: t`Changes show to everyone in the space.`
        Input { width: parent.width; label: t`Name`; text: "Ann Lee" }
        Input { width: parent.width; label: t`Handle`; text: "@ann" }
        actions: [
            Button { text: t`Cancel`; variant: "ghost"; onClicked: edit.reject() },
            Button { text: t`Save`; color: "primary"; onClicked: edit.accept() }
        ]
    }
    Dialog {
        id: confirm
        alert: true
        size: "sm"
        title: t`Delete the project?`
        description: t`Its files and history go with it. This cannot be undone.`
        actions: [
            Button { text: t`Cancel`; variant: "ghost"; onClicked: confirm.reject() },
            Button { text: t`Delete`; color: "error"; onClicked: confirm.accept() }
        ]
    }
}
