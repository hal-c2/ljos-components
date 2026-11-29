import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Components
Column {
    id: demo
    spacing: 8
    readonly property real alertWidth: Math.min(560, demo.width)

    Alert { width: demo.alertWidth; color: "info"; text: t`A new version is ready.` }
    Alert { width: demo.alertWidth; color: "success"; title: t`Saved`; text: t`Your changes are in.` }
    Alert { width: demo.alertWidth; color: "warning"; title: t`Low space`; text: t`Free 2 GB to keep syncing.` }
    Alert { width: demo.alertWidth; color: "info"; variant: "dash"; text: t`Drafts are kept on this device only.` }
    Alert {
        width: demo.alertWidth
        color: "error"
        variant: "solid"
        title: t`Not sent`
        text: t`The server did not answer.`
        // An outline or ghost button measures its ink against the base, so
        // on a solid alert's colour the action is a solid button.
        Button { text: t`Retry`; size: "sm"; color: "neutral" }
    }
}
