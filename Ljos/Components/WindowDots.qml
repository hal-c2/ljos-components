// The three dots at the start of a mockup's bar.
import Ljos.Ui
import Ljos.Core
import Ljos.Layout

Row {
    spacing: 8
    Accessible.ignored: true
    Repeater {
        model: 3
        Rectangle {
            width: 12
            height: 12
            radius: 6
            fill: Look.mix(Look.base300, Look.baseContent, 0.25)
        }
    }
}
