import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 16

    OtpInput { label: t`Code`; length: 6; groups: [3, 3]; text: "482" }
    OtpInput { label: t`PIN`; length: 4; secret: true; text: "12"; color: "primary"; size: "lg" }
    OtpInput { label: t`Key`; length: 5; letters: true; text: "AB7"; size: "sm" }
}
