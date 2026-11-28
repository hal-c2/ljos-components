import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 16

    Separator { width: demo.width }
    Separator { width: demo.width; text: t`or`; decorative: false }
    Separator { width: demo.width; text: t`Primary`; color: "primary" }
    Row {
        spacing: 12
        height: 24
        Text { text: t`Blog`; color: Look.baseContent; Layout.alignment: Align.VCenter }
        Separator { vertical: true; height: 20; Layout.alignment: Align.VCenter }
        Text { text: t`Docs`; color: Look.baseContent; Layout.alignment: Align.VCenter }
        Separator { vertical: true; height: 20; color: "secondary"; Layout.alignment: Align.VCenter }
        Text { text: t`Source`; color: Look.baseContent; Layout.alignment: Align.VCenter }
    }
}
