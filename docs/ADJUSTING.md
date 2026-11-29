# Adjusting a component in place

<!-- Written by tools/adjusting from registry.json: change the knobs there. -->

Every component of `Ljos.Components` is changed from the file that uses
it. Nothing here needs an edit of a component; one that does is a gap,
fixed in the component (or in Ljós) with a scenario first.

How a knob is reached:

- **property**: set it on the component (`ground: "#0e7c66"`). Colours
  default to the look and follow the theme until set; a set colour keeps
  the states derived from it (hover, press).
- **variant**: one of a few named ways to draw it (`variant: "outline"`,
  `size: "sm"`, `color: "primary"`).
- **look**: for every component at once, through `Look` (`Look.theme`,
  the radii, the border) or the app's `theme.json`.
- **part**: a part replaced whole by an item of the app's
  (`background: Rectangle { … }`, `delegate: Component { … }`); the
  component still lays it out and gives it its state.
- **signal**: behaviour, through the handler of a signal it gives
  (`onClicked`, `onAccepted`).

Every component also takes the look's theme (`Look.theme: "dracula"`)
and what any item takes (size, anchors, `Layout.*`, `visible`,
`opacity`).

## look

`Look`

```qml
// In the app's Main.qml: everything after it draws in it.
import Ljos.Components

Window {
    Component.onCompleted: {
        Look.theme = "nord"
        Look.radiusField = 999
        Look.primary = "#0e7c66"
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `theme` | choice: ``, `light`, `dark`, `abyss`, `acid`, `aqua`, `autumn`, `black`, `bumblebee`, `business`, `caramellatte`, `cmyk`, `coffee`, `corporate`, `cupcake`, `cyberpunk`, `dim`, `dracula`, `emerald`, `fantasy`, `forest`, `garden`, `halloween`, `lemonade`, `lofi`, `luxury`, `night`, `nord`, `pastel`, `retro`, `silk`, `sunset`, `synthwave`, `valentine`, `winter`, `wireframe` | look | One of the look's themes for every component; empty is Ljós's own, light or dark as the system is |
| `base100` | color | look | The page's ground |
| `base200` | color | look | A raised ground (cards, menus) |
| `base300` | color | look | Lines and the deepest ground |
| `baseContent` | color | look | Text on the grounds |
| `primary` | color | look | The primary colour; its `…Content` colour is the text on it |
| `secondary` | color | look | The secondary colour; its `…Content` colour is the text on it |
| `accent` | color | look | The accent colour; its `…Content` colour is the text on it |
| `neutral` | color | look | The neutral colour; its `…Content` colour is the text on it |
| `info` | color | look | Information; its `…Content` colour is the text on it |
| `success` | color | look | Success; its `…Content` colour is the text on it |
| `warning` | color | look | Warning; its `…Content` colour is the text on it |
| `error` | color | look | Error; its `…Content` colour is the text on it |
| `focusRing` | color | look | The keyboard's ring |
| `radiusSelector` | number | look | Corners of check boxes, badges and other small parts |
| `radiusField` | number | look | Corners of buttons, inputs and other fields |
| `radiusBox` | number | look | Corners of cards, dialogs and other boxes |
| `border` | number | look | The width of every line |
| `depth` | number | look | How much shadow and depth the parts take |

## button

`Button`

```qml
Button {
    text: t`Book`
    color: "primary"
    ground: "#0e7c66"
    radius: 999
    padding: 20
    font.weight: Font.Bold
    onClicked: console.log("booked")
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `variant` | choice (`L.Variant`) | variant | Solid, soft, outline, dash, ghost or link |
| `size` | choice (`L.Size`) | variant | Height, type size, padding and icon size together |
| `ground` | color | property | Its fill at rest; hover and press follow it |
| `ink` | color | property | Its text, icon and spinner |
| `line` | color | property | The line of an outline or a dash, or a base button's border |
| `radius` | number | property | The plate's corners (a joined button rounds only the row's outer ones) |
| `padding` | number | property | The space either side of the content |
| `font` | font | property | The text's family, size, weight and style (`font.weight: Font.Bold`) |
| `iconName` | icon | property | A Lucide icon before the text |
| `text` | text | property | What it says, and what a screen reader reads |
| `loading` | bool | property | Busy: a spinner for the icon, and presses do nothing |
| `wide` | bool | property | As wide as its parent gives it |
| `square` | bool | property | Square, for an icon alone |
| `circle` | bool | property | Round, for an icon alone |
| `background` | part | part | The plate, replaced whole |
| `contentItem` | part | part | The spinner, icon and text, replaced whole |
| `clicked` | signal | signal | A press by pointer, Space or a screen reader (`onClicked`) |
