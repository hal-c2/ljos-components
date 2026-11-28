// The gallery as a web page: `tools/web` builds it with ljos-web. The page
// is the gallery, filling the browser's window, in the theme its address
// names (`?theme=dark`, `?theme=cupcake`; none for Ljós's own look).
import Ljos.Ui
import Ljos.Core
import "../gallery"
import "address.js" as Address

Window {
    visible: true
    title: t`Components`

    Gallery {
        anchors.fill: parent
        theme: Address.theme()
    }
}
