// A choice of the look's theme, as daisyUI's theme controller: a Select
// of the named themes (`Look.themes`, or the ones given), headed by one
// for the system's own look. Picking one sets `Look.theme`, so everything
// drawn by this kit restyles at once; a theme set elsewhere shows here.
// A screen reader reads a combo box named by its label.
//
// ThemeSwap is the other form: one button between a light and a dark
// theme.
//
//     ThemeController { label: t`Theme`; themes: ["light", "dark", "cupcake"] }
import Ljos.Ui
import Ljos.Core
import Ljos.Design

Select {
    id: control

    // The themes to offer, by name; all of them unless given.
    property list<string> themes: Look.themes
    // The first entry: no named theme, the system's own look.
    property string systemText: t`System`

    label: t`Theme`
    // Shown with a capital, as daisyUI's own list does; set stays the name.
    model: [systemText].concat(themes.map((n: string): string => n.charAt(0).toUpperCase() + n.slice(1)))
    currentIndex: themes.indexOf(Look.theme) + 1

    function sync(): void {
        control.currentIndex = control.themes.indexOf(Look.theme) + 1
    }

    onActivated: (index: int) => {
        Look.theme = index > 0 ? (control.themes[index - 1] ?? "") : ""
    }

    Connections {
        target: Look
        function onThemeChanged(): void { control.sync() }
    }
}
