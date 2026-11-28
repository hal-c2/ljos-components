// The gallery as an app: `ljos run gallery/Main.qml`. The gallery fills
// the window and follows it as it is resized.
import Ljos.Ui
import Ljos.Core

Window {
    width: 1440
    height: 900
    visible: true
    title: t`Components`

    Gallery { anchors.fill: parent }
}
