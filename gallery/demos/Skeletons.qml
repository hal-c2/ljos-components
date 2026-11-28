import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Flow {
    id: demo
    spacing: 32
    readonly property real cardWidth: Math.min(320, demo.width)

    // A person still loading: a round picture and two lines.
    Row {
        spacing: 16
        Skeleton { width: 48; height: 48; circle: true }
        Column {
            spacing: 10
            Skeleton { width: Math.min(200, demo.cardWidth - 64); height: 14 }
            Skeleton { width: Math.min(140, demo.cardWidth - 64); height: 14 }
        }
    }
    // A card still loading: a picture and its text.
    Column {
        spacing: 12
        width: demo.cardWidth
        Skeleton { width: parent.width; height: 140 }
        Skeleton { width: parent.width * 0.7; height: 16 }
        Skeleton { width: parent.width; height: 12 }
        Skeleton { width: parent.width; height: 12 }
    }
}
