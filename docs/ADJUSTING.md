# Adjusting a component in place

<!-- Written by tools/adjusting from registry.json: change the knobs there. -->

Every component of `Ljos.Components` is changed from the file that uses
it. Nothing here needs an edit of a component; one that does is a gap,
fixed in the component (or in Ljós) with a scenario first.

How a knob is reached:

- **property**: set it on the component (`ground: "#0e7c66"`). Colours
  default to the look and follow the theme until set; a set colour keeps
  the states derived from it (hover, press). Where a component had a
  shorthand for its type (`fontSize`, `fontWeight`), that stays the
  default of its `font`, and `font.*` set wins.
- **variant**: one of a few named ways to draw it (`variant: "outline"`,
  `size: "sm"`, `color: "primary"`).
- **look**: for every component at once, through `Look` (`Look.theme`,
  the radii, the border) or the app's `theme.json`.
- **part**: a part replaced whole by an item of the app's
  (`background: Rectangle { … }`, `delegate: Component { … }`); the
  component still lays it out and gives it its state.
- **signal**: behaviour, through the handler of a signal it gives
  (`onClicked`, `onAccepted`).

A knob named `Type.name` (`Radio.mark`, `Toast.ground`) is set on that
part (each `Radio`, a toast of a `Toaster`'s delegate), not on the
component. A container's `font` (a dialog's, a card's) is its title's
type; the words under it take only its family.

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
        Look.primary = Look.accent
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

## glyph

`Glyph`

```qml
Glyph {
    name: "star"
    size: 32
    color: Look.ink("error", 3)
    strokeWidth: 2
    filled: true
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `name` | icon | property | Which Lucide icon it draws |
| `size` | number | property | Its width and height |
| `color` | color | property | Its stroke, and its fill when filled |
| `strokeWidth` | number | property | The stroke's width; thinner as it grows by default |
| `filled` | bool | property | Filled in rather than drawn as a line |

## spinner

`Spinner`

```qml
Spinner {
    size: "lg"
    ink: Look.ink("primary", 3)
    iconName: "loader-circle"
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Its size, as the other components' icons |
| `tone` | choice (`L.Color`) | variant | Which of the look's colours its ink comes from |
| `ink` | color | property | Its colour |
| `iconName` | icon | property | The mark it turns |
| `running` | bool | property | Turning (or, with reduced motion, breathing) |

## button

`Button`

```qml
Button {
    text: t`Book`
    color: "primary"
    ground: Look.primary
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

## badge

`Badge`

```qml
Badge {
    text: t`New`
    color: "accent"
    ground: Look.primary
    radius: 4
    padding: 10
    font.weight: Font.Bold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `variant` | choice (`L.Variant`) | variant | Solid, soft, outline, dash, ghost or link |
| `size` | choice (`L.Size`) | variant | Height, type size, padding and icon size together |
| `ground` | color | property | Its fill |
| `ink` | color | property | Its text and icon |
| `line` | color | property | Its border |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space either side of its text |
| `font` | font | property | Its text's family, size, weight and style |
| `iconName` | icon | property | A Lucide icon before the text |
| `text` | text | property | What it says |

## card

`Card`

```qml
Card {
    title: t`Plan`
    description: t`Everything in one place.`
    ground: Look.primary
    ink: Look.primaryContent
    radius: 4
    padding: 24
    font.pixelSize: 22
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Its padding together |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its title |
| `faint` | color | property | Its description |
| `line` | color | property | Its border |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space inside its edge |
| `font` | font | property | Its title's type; the description takes its family |
| `bordered` | bool | property | A border round it |
| `dashed` | bool | property | The border dashed |
| `title` | text | property | Its title |
| `description` | text | property | The line under the title |
| `content` | part | part | What it holds, below the description (its default property) |
| `actions` | part | part | Buttons at its foot |

## alert

`Alert`

```qml
Alert {
    width: 320
    color: "warning"
    title: t`Low space`
    text: t`Free 2 GB to keep syncing.`
    ground: Look.soft("warning")
    mark: Look.ink("warning", 3)
    radius: 0
    padding: 12
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `variant` | choice (`L.Variant`) | variant | Solid, soft, outline, dash, ghost or link |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its title and text |
| `mark` | color | property | Its icon |
| `line` | color | property | Its border |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space inside its edge |
| `font` | font | property | Its text's type; the title takes its family and size, DemiBold |
| `iconName` | icon | property | Its icon; one for its colour by default |
| `title` | text | property | Its title |
| `text` | text | property | What it says |
| `actions` | part | part | Buttons at its end (its default property) |

## input

`Input`

```qml
Input {
    label: t`Email`
    placeholder: t`you@example.com`
    ground: Look.base200
    line: Look.ink("primary", 3)
    radius: 999
    padding: 14
    font.pixelSize: 16
    onAccepted: console.log(text)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Height, type size and padding together |
| `color` | choice (`L.Color`) | variant | Which of the look's colours its focus edge is |
| `ground` | color | property | The field's fill |
| `ink` | color | property | What is typed, and the label |
| `line` | color | property | The field's edge at rest |
| `radius` | number | property | The field's corners |
| `padding` | number | property | The space inside the field |
| `font` | font | property | What is typed; the label and hint take its family |
| `label` | text | property | Above the field, and what a screen reader names it |
| `hint` | text | property | Below the field |
| `error` | text | property | Below the field in the error colour, in place of the hint |
| `placeholder` | text | property | Shown while it is empty |
| `text` | text | property | What it holds |
| `readOnly` | bool | property | Can be read and copied, not changed |
| `echoMode` | choice: `TextInput.Normal`, `TextInput.Password`, `TextInput.NoEcho`, `TextInput.PasswordEchoOnEdit` | property | How what is typed shows (TextInput.Password hides it) |
| `background` | part | part | The field's plate, replaced whole |
| `accepted` | signal | signal | Return in the field (`onAccepted`) |

## textarea

`Textarea`

```qml
Textarea {
    label: t`Notes`
    rows: 3
    ground: Look.base200
    radius: 4
    padding: 12
    font.family: "Serif"
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Type size and padding together |
| `color` | choice (`L.Color`) | variant | Which of the look's colours its focus edge is |
| `ground` | color | property | The field's fill |
| `ink` | color | property | What is typed, and the label |
| `line` | color | property | The field's edge at rest |
| `radius` | number | property | The field's corners |
| `padding` | number | property | The space inside the field |
| `font` | font | property | What is typed; the label and hint take its family |
| `rows` | number | property | How many lines tall it is |
| `label` | text | property | Above the field, and what a screen reader names it |
| `hint` | text | property | Below the field |
| `error` | text | property | Below the field in the error colour, in place of the hint |
| `placeholder` | text | property | Shown while it is empty |
| `text` | text | property | What it holds |
| `readOnly` | bool | property | Can be read and copied, not changed |
| `background` | part | part | The field's plate, replaced whole |

## select

`Select`

```qml
Select {
    label: t`Size`
    model: [t`Small`, t`Medium`, t`Large`]
    ground: Look.base200
    radius: 999
    padding: 14
    font.pixelSize: 16
    onActivated: index => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Height, type size and padding together |
| `color` | choice (`L.Color`) | variant | Which of the look's colours its focus edge is |
| `ghost` | bool | property | No fill or edge until hovered |
| `ground` | color | property | The box's fill; hover follows it |
| `ink` | color | property | The chosen text and the label |
| `faint` | color | property | The placeholder and the arrow |
| `line` | color | property | The box's edge at rest |
| `radius` | number | property | The box's corners |
| `padding` | number | property | The space inside the box |
| `font` | font | property | The chosen text and the rows; the label and hint take its family |
| `label` | text | property | Above the box, and what a screen reader names it |
| `hint` | text | property | Below the box |
| `error` | text | property | Below the box in the error colour, in place of the hint |
| `placeholder` | text | property | Shown while nothing is chosen |
| `background` | part | part | The box's plate, replaced whole |
| `contentItem` | part | part | The chosen text, replaced whole |
| `indicator` | part | part | The arrow, replaced whole |
| `delegate` | part | part | Each row of the list |
| `activated` | signal | signal | A row was chosen (`onActivated: index => …`) |

## checkbox

`Checkbox`

```qml
Checkbox {
    text: t`Remember me`
    checked: true
    mark: Look.primary
    markInk: Look.primaryContent
    radius: 999
    font.pixelSize: 16
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `size` | choice (`L.Size`) | variant | Box size and type size together |
| `ground` | color | property | The box unticked; hover follows it |
| `line` | color | property | The box's edge unticked |
| `mark` | color | property | The box ticked |
| `markInk` | color | property | The tick |
| `markLine` | color | property | The box's edge ticked |
| `ink` | color | property | Its text |
| `radius` | number | property | The box's corners |
| `font` | font | property | Its text's type |
| `text` | text | property | What it says, and what a screen reader names it |
| `hint` | text | property | A line under the text |
| `toggled` | signal | signal | Ticked or unticked by the user (`onToggled`) |

## switch

`Switch`

```qml
Switch {
    text: t`Wi-Fi`
    checked: true
    mark: Look.primary
    thumb: Look.base100
    radius: 4
    font.weight: Font.DemiBold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `size` | choice (`L.Size`) | variant | Track size and type size together |
| `ground` | color | property | The track off; hover follows it |
| `line` | color | property | The track's edge off |
| `thumb` | color | property | The knob off |
| `mark` | color | property | The track on |
| `markInk` | color | property | The knob on |
| `markLine` | color | property | The track's edge on |
| `ink` | color | property | Its text |
| `radius` | number | property | The track's corners |
| `font` | font | property | Its text's type |
| `text` | text | property | What it says, and what a screen reader names it |
| `hint` | text | property | A line under the text |
| `toggled` | signal | signal | Turned on or off by the user (`onToggled`) |

## radio-group

`Radio`, `RadioGroup`

```qml
RadioGroup {
    label: t`Plan`
    model: [t`Free`, t`Pro`, t`Team`]
    currentIndex: 0
    font.pixelSize: 16
    delegate: Radio {
        required property string modelData
        text: modelData
        mark: Look.primary
    }
    onActivated: index => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `size` | choice (`L.Size`) | variant | Each radio's size and type size |
| `horizontal` | bool | property | Its radios in a row |
| `font` | font | property | Each radio's text; the label takes its family |
| `label` | text | property | Above it, and what a screen reader names it |
| `hint` | text | property | Below it |
| `error` | text | property | Below it in the error colour, in place of the hint |
| `delegate` | part | part | Each choice: a Radio with modelData and index; a radio given `chosen` is ticked as currentIndex says |
| `activated` | signal | signal | A choice was made (`onActivated: index => …`) |
| `Radio.ground` | color | property | A radio's circle unticked (on a Radio, or in the delegate) |
| `Radio.line` | color | property | A radio's edge |
| `Radio.mark` | color | property | A radio's dot |
| `Radio.ink` | color | property | A radio's text |

## tabs

`Tab`, `Tabs`

```qml
Tabs {
    model: [t`Day`, t`Week`, t`Month`]
    variant: "box"
    ground: Look.base200
    mark: Look.primary
    radius: 999
    padding: 20
    onActivated: index => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `variant` | choice: `border`, `lift`, `box` | variant | Underlined, lifted or boxed |
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `size` | choice (`L.Size`) | variant | Height, type size and padding together |
| `ink` | color | property | The current tab's text |
| `faint` | color | property | The other tabs' text |
| `mark` | color | property | The current tab's underline or box |
| `ground` | color | property | The bar's fill (box) |
| `line` | color | property | The bar's line, and a lifted tab's edge |
| `radius` | number | property | The bar's and the tabs' corners |
| `padding` | number | property | The space either side of each tab's text |
| `font` | font | property | The tabs' text; the current one is DemiBold |
| `label` | text | property | What a screen reader names it |
| `icons` | icon | property | A Lucide icon for each tab, in the model's order |
| `delegate` | part | part | Each tab: a Tab with modelData and index |
| `activated` | signal | signal | A tab was chosen (`onActivated: index => …`) |

## dialog

`Dialog`

```qml
Dialog {
    id: confirm
    title: t`Delete the project?`
    description: t`Its files go with it.`
    alert: true
    ground: Look.base100
    radius: 4
    padding: 32
    font.pixelSize: 22
    actions: [
        Button { text: t`Cancel`; variant: "ghost"; onClicked: confirm.reject() },
        Button { text: t`Delete`; color: "error"; onClicked: confirm.accept() }
    ]
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | Its width |
| `alert` | bool | property | Only Escape or an action closes it; read as an alert dialog |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its title |
| `faint` | color | property | Its description |
| `line` | color | property | Its border |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space inside its edge |
| `font` | font | property | Its title's type; the description takes its family |
| `title` | text | property | Its title, and what a screen reader names it |
| `description` | text | property | The line under the title |
| `content` | part | part | What it holds (its default property) |
| `actions` | part | part | Buttons at its foot |
| `accepted` | signal | signal | `accept()` was called (`onAccepted`) |
| `rejected` | signal | signal | Closed by Escape, a press outside or `reject()` (`onRejected`) |

## sheet

`Sheet`

```qml
Sheet {
    id: filters
    side: "left"
    title: t`Filters`
    ground: Look.base200
    padding: 32
    font.pixelSize: 22
    actions: [Button { text: t`Apply`; color: "primary"; onClicked: filters.accept() }]
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `side` | choice: `left`, `right`, `top`, `bottom` | variant | The edge it comes from |
| `size` | choice (`L.Size`) | variant | How far it reaches in |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its title |
| `faint` | color | property | Its description |
| `line` | color | property | Its inner edge |
| `padding` | number | property | The space inside its edge |
| `font` | font | property | Its title's type; the description takes its family |
| `title` | text | property | Its title, and what a screen reader names it |
| `description` | text | property | The line under the title |
| `content` | part | part | What it holds (its default property) |
| `actions` | part | part | Buttons at its foot |
| `accepted` | signal | signal | `accept()` was called (`onAccepted`) |
| `rejected` | signal | signal | Closed by Escape, the shade or its close button (`onRejected`) |

## dropdown-menu

`DropdownMenu`, `DropdownItem`, `DropdownSeparator`

```qml
DropdownMenu {
    id: options
    title: t`Options`
    ground: Look.base200
    radius: 4
    DropdownItem { text: t`Copy`; iconName: "copy"; shortcut: "Ctrl+C"; ink: Look.baseContent; litGround: Look.shade(Look.base200, Look.baseContent, 0.2) }
    DropdownSeparator { line: Look.shade(Look.base200, Look.baseContent, 0.2) }
    DropdownItem { text: t`Delete`; iconName: "trash"; destructive: true }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `ground` | color | property | What the menu is drawn on |
| `line` | color | property | The menu's border |
| `radius` | number | property | The menu's corners |
| `padding` | number | property | The space round its rows |
| `title` | text | property | What a screen reader names it |
| `delegate` | part | part | The row it makes for an Action given to it |
| `DropdownItem.ink` | color | property | A row's text and check |
| `DropdownItem.faint` | color | property | A row's icon |
| `DropdownItem.keysInk` | color | property | A row's keys |
| `DropdownItem.ground` | color | property | A row at rest |
| `DropdownItem.litGround` | color | property | A row the pointer or the keys are on |
| `DropdownItem.radius` | number | property | A row's corners |
| `DropdownItem.padding` | number | property | The space either side of a row's content |
| `DropdownItem.font` | font | property | A row's text; the keys take its family |
| `DropdownItem.iconName` | icon | property | A Lucide icon before a row's text |
| `DropdownItem.shortcut` | text | property | The keys that run a row |
| `DropdownItem.destructive` | bool | property | A row in the error colour |
| `DropdownItem.checkable` | bool | property | A row that toggles, with a check |
| `DropdownItem.triggered` | signal | signal | A row was run (`onTriggered`) |
| `DropdownSeparator.line` | color | property | A separator's colour |

## tooltip

`Tooltip`

```qml
Button {
    iconName: "copy"; square: true; text: t`Copy`
    Tooltip {
        text: t`Copy the link`
        side: "bottom"
        ground: Look.primary
        radius: 2
        padding: 8
        font.pixelSize: 14
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `side` | choice: `top`, `bottom`, `left`, `right` | variant | Which side of the control it shows on |
| `color` | choice (`L.Color`) | variant | Which of the look's colours it is drawn in |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its text |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space round its text; the sides take 4 more |
| `font` | font | property | Its text's type |
| `delay` | number | property | How long the pointer or keyboard rests before it shows, in ms |
| `gap` | number | property | The space between it and the control |
| `text` | text | property | What it says |

## popover

`Popover`

```qml
Button {
    id: dims
    text: t`Dimensions`
    onClicked: sizes.opened ? sizes.close() : sizes.open()
    Popover {
        id: sizes
        title: t`Dimensions`
        description: t`Set the size of the layer.`
        ground: Look.base200
        radius: 4
        padding: 24
        Input { width: parent.width; label: t`Width`; text: "100%" }
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `edge` | choice: `Edge.Bottom`, `Edge.Top`, `Edge.Left`, `Edge.Right` | variant | The side it opens on |
| `ground` | color | property | What it is drawn on |
| `ink` | color | property | Its title |
| `faint` | color | property | Its description |
| `line` | color | property | Its border |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space inside its edge |
| `font` | font | property | Its title's type; the description takes its family |
| `title` | text | property | Its title, and what a screen reader names it |
| `description` | text | property | The line under the title |
| `content` | part | part | What it holds (its default property) |

## toast

`Toast`, `Toaster`

```qml
Toaster {
    id: toaster
    position: "top-center"
    delegate: Toast {
        required property int noticeKey
        required property string noticeTitle
        key: noticeKey
        title: noticeTitle
        ground: Look.neutral
        ink: Look.neutralContent
        radius: 999
        onGone: toaster.drop(key)
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `position` | choice: `top-left`, `top-center`, `top-right`, `bottom-left`, `bottom-center`, `bottom-right` | variant | Where the stack shows |
| `duration` | number | property | How long a notice stays, in ms, unless given its own |
| `limit` | number | property | How many show at once |
| `margin` | number | property | The space between the stack and the window's edges |
| `hotkey` | text | property | The keys that take the keyboard to the newest notice |
| `delegate` | part | part | What each notice is made from: a Toast taking the notice* roles, calling drop(key) when gone |
| `acted` | signal | signal | A notice's action was pressed (`onActed: (key, action) => …`) |
| `Toast.ground` | color | property | A notice's fill |
| `Toast.ink` | color | property | A notice's title |
| `Toast.faint` | color | property | The line under the title |
| `Toast.mark` | color | property | A notice's icon |
| `Toast.line` | color | property | A notice's border |
| `Toast.radius` | number | property | A notice's corners |
| `Toast.padding` | number | property | The space inside a notice |
| `Toast.font` | font | property | A notice's title; the line under it takes its family |
| `Toast.iconName` | icon | property | A notice's icon; one for its colour by default |

## avatar

`Avatar`, `AvatarGroup`

```qml
Avatar {
    name: "Ada Lovelace"
    size: "lg"
    shape: "rounded"
    ground: Look.primary
    ink: Look.primaryContent
    radius: 8
    font.weight: Font.Bold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `name` | text | property | Whose it is: its initials, and what a screen reader reads |
| `source` | text | property | The picture; the initials show until it loads |
| `size` | choice (`L.Size`) | variant | Its side, from xs to xl |
| `shape` | choice: `circle`, `rounded`, `square` | variant | Round, rounded or square |
| `color` | choice (`L.Color`) | variant | Which of the look's colours the initials sit on |
| `ring` | choice (`L.Color`) | variant | A ring around it in one of the look's colours ("" for none) |
| `status` | choice: ``, `online`, `offline` | variant | A dot that says online or offline |
| `ground` | color | property | The ground of the initials |
| `ink` | color | property | The initials' colour |
| `line` | color | property | The ring's colour |
| `radius` | number | property | Its corners, the picture cut to them |
| `font` | font | property | The initials' family, size, weight and style |
| `max` | number | property | In an AvatarGroup, how many show before the rest are counted |
| `spacing` | number | property | In an AvatarGroup, how far they overlap (negative) or stand apart |

## skeleton

`Skeleton`

```qml
Column {
    spacing: 10
    Skeleton { width: 200; height: 16; ground: Look.base300; radius: 2 }
    Skeleton { width: 160; height: 12; ground: Look.base300; radius: 2 }
    Skeleton { width: 180; height: 12; ground: Look.base300; radius: 2 }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `circle` | bool | property | Round, as a stand-in for an avatar |
| `ground` | color | property | Its tint; the light that sweeps is mixed from it |
| `radius` | number | property | Its corners |
| `running` | bool | property | Whether the light sweeps (still with reduced motion) |

## progress

`Progress`, `RadialProgress`

```qml
Progress {
    width: 220
    value: 0.6
    label: t`Uploading`
    ink: Look.primary
    track: Look.base300
    thickness: 12
    radius: 2
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `value` | number | property | How far it is, from `from` to `to` |
| `indeterminate` | bool | property | Not knowing how far: a short fill sweeps (pulses with reduced motion) |
| `label` | text | property | What a screen reader calls it |
| `color` | choice (`L.Color`) | variant | Which of the look's colours it fills in |
| `ink` | color | property | The fill (the ring of a RadialProgress) |
| `track` | color | property | The track under the fill |
| `thickness` | number | property | How thick the bar or the ring's line is |
| `radius` | number | property | The bar's corners (round until set) |
| `side` | number | property | A RadialProgress's width |
| `showsValue` | bool | property | Whether a RadialProgress writes the value in its middle |
| `valueInk` | color | property | The colour of a RadialProgress's value |
| `font` | font | property | The type of a RadialProgress's value |
| `background` | part | part | The bar's track, replaced whole |
| `contentItem` | part | part | The fill (or the ring), replaced whole |

## table

`Table`

```qml
Table {
    width: 280
    columns: [{ key: "name", title: t`Name`, sortable: true }, { key: "size", title: t`Size`, align: "end" }]
    rows: [{ name: "notes.md", size: "4 kB" }, { name: "photo.jpg", size: "2 MB" }]
    zebra: true
    headerGround: Look.base200
    stripe: Look.base200
    line: Look.base300
    radius: 4
    padding: 12
    font.pixelSize: 15
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `columns` | list | property | Its columns: key, title, sortable, align, width |
| `rows` | list | property | Its rows: a cell under each column's key |
| `selection` | choice (`T.Selection`) | variant | Whether a click selects none, one or many rows |
| `zebra` | bool | property | Every other row striped |
| `pinned` | bool | property | The header stays as the rows scroll |
| `size` | choice (`L.Size`) | variant | Its rows' height and its type |
| `ground` | color | property | The rows' ground; hover follows it |
| `ink` | color | property | The cells' words and a sorted header's |
| `line` | color | property | Its edge and the rules between rows |
| `headerGround` | color | property | The header's ground |
| `stripe` | color | property | A striped row's ground |
| `selectedGround` | color | property | A selected row's ground |
| `radius` | number | property | Its corners |
| `padding` | number | property | The space at either side of a cell's words |
| `font` | font | property | The cells' type; the header's is a step smaller and bolder |
| `delegate` | part | part | A cell, given a T.CellData as modelData (column, row, rowIndex, text, width) |

## breadcrumb

`Breadcrumb`

```qml
Breadcrumb {
    items: [t`Home`, t`Docs`, t`Components`]
    iconName: "chevron-right"
    linkInk: Look.ink("primary", 4.5)
    spacing: 8
    font.pixelSize: 15
    onActivated: (index: int) => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `items` | list | property | The steps; the last is the page itself |
| `maxItems` | number | property | More steps than this fold into an ellipsis (0: never) |
| `size` | choice (`L.Size`) | variant | Its type and icons |
| `label` | text | property | What a screen reader calls it |
| `ink` | color | property | The page itself and a hovered link |
| `linkInk` | color | property | The links at rest and the separators |
| `iconName` | icon | property | The Lucide icon between the steps |
| `spacing` | number | property | The space around each separator |
| `font` | font | property | The links' type; the page itself is at least medium |

## pagination

`Pagination`

```qml
Pagination {
    pages: 12
    page: 4
    ink: Look.ink("primary", 4.5)
    line: Look.ink("primary", 3)
    radius: 999
    font.pixelSize: 15
    onPageChanged: console.log(page)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `page` | number | property | The current page, from 1 |
| `pages` | number | property | How many pages there are |
| `siblings` | number | property | How many pages show either side of the current one |
| `labels` | bool | property | Whether previous and next say so in words |
| `size` | choice (`L.Size`) | variant | Its buttons' size |
| `label` | text | property | What a screen reader calls it |
| `ink` | color | property | The numbers, the arrows and the words |
| `line` | color | property | The current page's outline |
| `radius` | number | property | Every button's corners |
| `font` | font | property | The numbers' and words' type; the current page's number is bolder |

## accordion

`Accordion`

```qml
Accordion {
    width: 320
    sections: [{ title: t`Shipping`, text: t`Two to five days.` }, { title: t`Returns`, text: t`Thirty days.` }]
    iconName: "plus"
    ground: Look.base200
    line: Look.base300
    font.weight: Font.DemiBold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `sections` | list | property | Its sections: a title and the words it opens on |
| `multiple` | bool | property | Whether more than one section can be open |
| `open` | list | property | Which sections are open |
| `size` | choice (`L.Size`) | variant | Its type and headers' height |
| `ground` | color | property | The headers' ground |
| `ink` | color | property | The titles and the words |
| `line` | color | property | The rule under each section |
| `iconName` | icon | property | The Lucide icon that turns as a section opens |
| `font` | font | property | The titles' type; the words take its family, size and style |

## command-palette

`CommandPalette`

```qml
CommandPalette {
    id: finder
    commands: [{ id: "new", title: t`New file`, group: t`File`, shortcut: "Ctrl+N" }]
    ground: Look.base200
    ink: Look.baseContent
    line: Look.shade(Look.base200, Look.baseContent, 0.2)
    radius: 16
    font.pixelSize: 16
    onTriggered: (id: string) => console.log(id)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `commands` | list | property | Its commands: id, title, group, shortcut, keywords |
| `label` | text | property | What a screen reader calls it |
| `placeholder` | text | property | What the empty field says |
| `empty` | text | property | What it says when nothing matches |
| `ground` | color | property | Its ground; the current line's follows it |
| `ink` | color | property | What is typed and the commands' titles |
| `line` | color | property | Its edge and the rule under the field |
| `muted` | color | property | Its hint, headings and shortcuts |
| `radius` | number | property | Its corners |
| `font` | font | property | The field's and the commands' type; headings and shortcuts are smaller |
| `delegate` | part | part | A line, given a C.Entry as modelData (a heading when its command is -1) |

## date-picker

`DatePicker`, `Calendar`

```qml
DatePicker {
    label: t`Due`
    iconName: "calendar"
    chosenGround: Look.primary
    chosenInk: Look.primaryContent
    radius: 999
    boxRadius: 16
    onPicked: (date: C.PlainDate) => console.log(date)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `label` | text | property | What a screen reader calls it |
| `placeholder` | text | property | What the field says without a date |
| `pattern` | text | property | How the date is written (the locale's long pattern) |
| `size` | choice (`L.Size`) | variant | Its height, type, icons and days |
| `ground` | color | property | The field's, the popover's and the days' ground |
| `ink` | color | property | The date, the month and the days |
| `line` | color | property | The field's, the popover's and today's edge |
| `radius` | number | property | The field's, the month buttons' and the days' corners |
| `boxRadius` | number | property | The popover's corners |
| `hoverGround` | color | property | A hovered day's or button's ground |
| `chosenGround` | color | property | The picked day's ground |
| `chosenInk` | color | property | The picked day's number |
| `iconName` | icon | property | The Lucide icon in the field |
| `font` | font | property | The field's and the calendar's type |

## combobox

`Combobox`

```qml
Combobox {
    label: t`Framework`
    options: [{ value: "solid", label: "SolidJS" }, { value: "svelte", label: "Svelte" }]
    ground: Look.base200
    line: Look.base300
    radius: 999
    boxRadius: 12
    leftPadding: 18
    onPicked: (value: string) => console.log(value)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `options` | list | property | Its options: a value and a label |
| `value` | text | property | The picked option's value |
| `label` | text | property | What a screen reader calls it |
| `placeholderText` | text | property | What the empty field says |
| `empty` | text | property | What the list says when nothing matches |
| `size` | choice (`L.Size`) | variant | Its height, type and icon |
| `ground` | color | property | The field's and the list's ground; the current option's follows it |
| `ink` | color | property | What is typed, the options and the tick |
| `line` | color | property | The field's and the list's edge |
| `radius` | number | property | The field's corners |
| `boxRadius` | number | property | The list's corners |
| `leftPadding` | number | property | The space before what is typed |
| `rightPadding` | number | property | The space after it, the chevrons in it |
| `font` | font | property | The field's and the options' type |
| `delegate` | part | part | An option, given its index into options as modelData |

## separator

`Separator`

```qml
Separator {
    width: 220
    text: t`or`
    line: Look.ink("error", 3)
    thickness: 2
    ink: Look.ink("error", 4.5)
    font.weight: Font.DemiBold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `vertical` | bool | property | Down rather than across |
| `text` | text | property | A word in the line's middle |
| `color` | choice (`L.Color`) | variant | Which of the look's colours the line is in |
| `size` | choice (`L.Size`) | variant | The word's size and the gap around it |
| `line` | color | property | The line's colour |
| `thickness` | number | property | How thick the line is |
| `ink` | color | property | The word's colour |
| `font` | font | property | The word's family, size, weight and style |
| `decorative` | bool | property | Only drawn; false reads it to a screen reader as a separator |

## kbd

`Kbd`

```qml
Kbd {
    keys: ["Ctrl", "K"]
    ground: Look.base300
    ink: Look.baseContent
    line: Look.baseContent
    radius: 2
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `text` | text | property | One key's name |
| `keys` | text | property | Several keys pressed together, with + between |
| `size` | choice (`L.Size`) | variant | The cap's height and the type's size |
| `ground` | color | property | Each cap's fill |
| `ink` | color | property | The key's name |
| `line` | color | property | Each cap's edge and its thicker foot |
| `radius` | number | property | Each cap's corners |
| `font` | font | property | The keys' family (monospace), size, weight and style |
| `spacing` | number | property | The space between the keys of a chord |

## slider

`Slider`

```qml
Slider {
    width: 220
    label: t`Warmth`
    value: 0.4
    ink: Look.warning
    thumb: Look.base100
    thickness: 10
    knob: 24
    onMoved: console.log(value)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `value` | number | property | Where the thumb is, from `from` to `to` |
| `stepSize` | number | property | How far a step of the keys moves it |
| `label` | text | property | What a screen reader calls it |
| `color` | choice (`L.Color`) | variant | Which of the look's colours fills it |
| `size` | choice (`L.Size`) | variant | Its height, the track's thickness and the thumb's side |
| `ink` | color | property | The filled track and the thumb's edge |
| `track` | color | property | The track beyond the value, and the halo |
| `thumb` | color | property | The thumb's fill |
| `thickness` | number | property | How thick the track is |
| `radius` | number | property | The track's corners (round until set) |
| `knob` | number | property | The thumb's side |
| `background` | part | part | The track, replaced whole |
| `handle` | part | part | The thumb, replaced whole |
| `moved` | signal | signal | The user moved it (`onMoved`) |

## toggle

`Toggle`

```qml
Toggle {
    text: t`Starred`
    iconName: "star"
    checked: true
    variant: "outline"
    ground: Look.primary
    ink: Look.primaryContent
    radius: 999
    onToggled: console.log(checked)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `text` | text | property | What it says, and what a screen reader reads |
| `checked` | bool | property | Whether it is on |
| `color` | choice (`L.Color`) | variant | The colour it takes when on |
| `variant` | choice: `ghost`, `outline` | variant | No edge, or an outline |
| `size` | choice (`L.Size`) | variant | Height, type size, padding and icon size together |
| `ground` | color | property | Its fill when on |
| `ink` | color | property | Its text and icon |
| `line` | color | property | The outline's colour |
| `radius` | number | property | The plate's corners |
| `padding` | number | property | The space either side of the content |
| `font` | font | property | The text's family, size, weight and style |
| `iconName` | icon | property | A Lucide icon before the text |
| `square` | bool | property | Square, for an icon alone |
| `background` | part | part | The plate, replaced whole |
| `contentItem` | part | part | The icon and text, replaced whole |
| `toggled` | signal | signal | The user flipped it (`onToggled`) |

## toggle-group

`ToggleGroup`

```qml
ToggleGroup {
    label: t`View`
    model: [t`Day`, t`Week`, t`Month`]
    currentIndex: 0
    variant: "outline"
    radius: 999
    onActivated: (index: int) => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `model` | text | property | The text of each toggle |
| `icons` | text | property | A Lucide icon for each toggle |
| `multiple` | bool | property | Any number on at once, rather than one |
| `currentIndex` | number | property | Which is on in a group of one choice (-1 for none) |
| `color` | choice (`L.Color`) | variant | The colour a toggle takes when on |
| `variant` | choice: `ghost`, `outline` | variant | No edges, or outlines that share their seams |
| `size` | choice (`L.Size`) | variant | The toggles' size |
| `radius` | number | property | The corners of the row's outer toggles |
| `square` | bool | property | Icons alone, the text read by a screen reader |
| `activated` | signal | signal | The user flipped one: its index (`onActivated`) |

## swap

`Swap`

```qml
Swap {
    text: t`Dark mode`
    textOff: t`Light`
    textOn: t`Dark`
    size: "lg"
    effect: "flip"
    ink: Look.ink("warning", 4.5)
    ground: Look.base200
    radius: 999
    onToggled: console.log(checked)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `text` | text | property | What a screen reader calls it |
| `iconOff` | icon | property | The Lucide icon shown off |
| `iconOn` | icon | property | The Lucide icon shown on |
| `textOff` | text | property | The word shown off, where no icon is given |
| `textOn` | text | property | The word shown on, where no icon is given |
| `effect` | choice: `rotate`, `flip`, `fade` | variant | How the marks change places |
| `color` | choice (`L.Color`) | variant | Which of the look's colours the marks are in |
| `size` | choice (`L.Size`) | variant | Its size and the marks' |
| `ink` | color | property | The marks' colour |
| `ground` | color | property | Its fill at rest (none until set); hover follows it |
| `radius` | number | property | The plate's corners |
| `font` | font | property | The words' family, size, weight and style |
| `checked` | bool | property | Whether the on mark shows |
| `background` | part | part | The plate, replaced whole |
| `contentItem` | part | part | The two marks, replaced whole |
| `toggled` | signal | signal | The user flipped it (`onToggled`) |

## join

`Join`

```qml
Join {
    label: t`Pages`
    Button { text: "1"; radius: 999 }
    Button { text: "2" }
    Button { text: "3"; radius: 999 }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `label` | text | property | What a screen reader calls the group |
| `vertical` | bool | property | Stands the row up |
| `children` | part | part | What is joined: each Button or Toggle keeps its own colours and corners, only the outer ones rounded |

## input-group

`InputGroup`

```qml
InputGroup {
    label: t`Price`
    prefix: "$"
    suffix: "USD"
    ground: Look.base200
    radius: 999
    padding: 18
    font.weight: Font.Bold
    onAccepted: console.log(text)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The colour of its edge while it has the keyboard |
| `size` | choice (`L.Size`) | variant | Height, type size and padding together |
| `ground` | color | property | The frame's fill |
| `ink` | color | property | The typed text |
| `line` | color | property | The frame's edge at rest; focus and an error still take it |
| `muted` | color | property | The glyphs and words at its ends, and the placeholder |
| `radius` | number | property | The frame's corners |
| `padding` | number | property | The space between the frame's edge and what is in it |
| `font` | font | property | The type of the text and the words at its ends (`font.weight: Font.Bold`) |
| `startIcon` | icon | property | A Lucide glyph at its start |
| `endIcon` | icon | property | A Lucide glyph at its end |
| `prefix` | text | property | A word fixed at its start |
| `suffix` | text | property | A word fixed at its end |
| `label` | text | property | The name above it, and what a screen reader calls it |
| `hint` | text | property | A line of help below it |
| `error` | text | property | Marks it invalid and says why, in place of the hint |
| `placeholder` | text | property | What it shows while empty |
| `actions` | part | part | Buttons and other things put inside its end (its children) |
| `accepted` | signal | signal | Enter in the field (`onAccepted`) |

## otp-input

`OtpInput`

```qml
OtpInput {
    label: t`Code`
    length: 6
    groups: [3, 3]
    ground: Look.base200
    radius: 999
    font.weight: Font.Black
    onCompleted: (code: string) => console.log(code)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The colour of the box the next character goes into |
| `size` | choice (`L.Size`) | variant | The boxes' side and type size |
| `ground` | color | property | A box's fill |
| `ink` | color | property | The characters |
| `line` | color | property | A box's edge at rest; the next box still takes the focus colour |
| `radius` | number | property | A box's corners |
| `font` | font | property | The characters' type (`font.weight: Font.Black`) |
| `length` | number | property | How many characters the code has |
| `letters` | bool | property | Letters as well as digits |
| `secret` | bool | property | The characters hidden, as dots |
| `label` | text | property | What a screen reader calls it |
| `delegate` | part | part | A box, replaced whole; it is given its place as `modelData`, and reads `text` and `cursor` |
| `completed` | signal | signal | The code is whole (`onCompleted`, with the code) |

## file-input

`FileInput`

```qml
FileInput {
    label: t`Avatar`
    color: "primary"
    ground: Look.base200
    radius: 0
    font.italic: true
    button.radius: 0
    onChosen: console.log(file)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The look's colour its button is drawn in |
| `size` | choice (`L.Size`) | variant | Height, type size and padding together |
| `ground` | color | property | The frame's fill |
| `ink` | color | property | The chosen file's name |
| `line` | color | property | The frame's edge; an error still takes it |
| `muted` | color | property | "No file chosen" |
| `radius` | number | property | The frame's corners |
| `padding` | number | property | The space either side of the file's name |
| `font` | font | property | The file name's type (`font.italic: true`) |
| `action` | text | property | What its button says |
| `label` | text | property | The name above it, and what a screen reader calls it |
| `hint` | text | property | A line of help below it |
| `error` | text | property | Marks it invalid and says why, in place of the hint |
| `multiple` | bool | property | More than one file |
| `button` | part | part | Its "Choose file" Button, whose knobs a using file sets (`button.radius: 0`) |
| `chosen` | signal | signal | A file was chosen (`onChosen`; read `file` or `files`) |

## rating

`Rating`

```qml
Rating {
    label: t`Taste`
    icon: "star"
    value: 3
    lit: Look.ink("warning", 3)
    unlit: Look.base300
    spacing: 6
    onRated: (stars: int) => console.log(stars)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The look's colour a lit star is drawn in |
| `size` | choice (`L.Size`) | variant | The stars' size |
| `lit` | color | property | A lit star |
| `unlit` | color | property | An unlit star |
| `spacing` | number | property | The gap between the stars |
| `icon` | icon | property | The Lucide mark each star is drawn with |
| `count` | number | property | How many stars |
| `clearable` | bool | property | A click on the star already picked clears it |
| `readOnly` | bool | property | Shows a rating that cannot be changed |
| `label` | text | property | What a screen reader calls it |
| `delegate` | part | part | A star, replaced whole; given its place as `modelData`, lit while it is below `litCount` |
| `rated` | signal | signal | The user picked a number of stars (`onRated`) |

## filter

`Filter`

```qml
Filter {
    label: t`Size`
    model: [t`S`, t`M`, t`L`]
    color: "secondary"
    variant: "soft"
    spacing: 2
    reset.radius: 999
    onActivated: (i: int) => console.log(i)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The look's colour of the choice picked |
| `variant` | choice: `ghost`, `outline`, `soft` | variant | How a choice is drawn |
| `size` | choice (`L.Size`) | variant | The choices' and the reset button's size |
| `spacing` | number | property | The gap between the choices |
| `icons` | icon | property | A Lucide icon for each choice, in order |
| `resetText` | text | property | What the reset button says to a screen reader |
| `reset` | part | part | The reset Button, whose knobs a using file sets (`reset.radius: 999`) |
| `delegate` | part | part | A choice, replaced whole; given `modelData` and `index`, it calls `pick(index)` |
| `activated` | signal | signal | A choice was picked, or -1 for all shown again (`onActivated`) |

## fab

`Fab`

```qml
Fab {
    text: t`Add`
    model: [t`Song`, t`Album`]
    icons: ["music", "disc"]
    ground: Look.primary
    labelRadius: 999
    font.weight: Font.Bold
    onActivated: (i: int) => console.log(i)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The look's colour of the button |
| `size` | choice (`L.Size`) | variant | The button's size; the actions are a step smaller |
| `ground` | color | property | The button's fill; hover and press follow it |
| `ink` | color | property | The button's mark |
| `labelGround` | color | property | An action's name plate |
| `labelInk` | color | property | An action's name |
| `labelLine` | color | property | The edge of an action's name plate |
| `labelRadius` | number | property | The corners of an action's name plate |
| `font` | font | property | The actions' names' type (`font.weight: Font.Bold`) |
| `iconName` | icon | property | The button's Lucide mark while closed |
| `closeIcon` | icon | property | The button's mark while the actions are open |
| `icons` | icon | property | A Lucide icon for each action, in order |
| `labelled` | bool | property | Each action's name beside it |
| `text` | text | property | What a screen reader calls the button |
| `button` | part | part | The round Button, whose knobs a using file sets (`button.variant: "soft"`) |
| `delegate` | part | part | An action, replaced whole; given `modelData` and `index`, it calls `trigger(index)` |
| `activated` | signal | signal | An action was clicked (`onActivated`) |

## theme-controller

`ThemeController`, `ThemeSwap`

```qml
ThemeController {
    label: t`Theme`
    themes: ["light", "dark", "cupcake"]
    names: [t`Day`, t`Night`, t`Cupcake`]
    size: "sm"
    ghost: true
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `themes` | text | property | The named themes it offers, in order (all of them unless given) |
| `names` | text | property | What each theme is called, in the order of `themes` |
| `systemText` | text | property | What the first entry, the system's own look, is called |
| `label` | text | property | The name above it, and what a screen reader calls it |
| `color` | choice (`L.Color`) | variant | The colour of its edge while it has the keyboard (a Select's) |
| `size` | choice (`L.Size`) | variant | Height, type size and padding together (a Select's) |
| `ghost` | bool | variant | No edge or fill until hovered (a Select's) |
| `box` | part | part | The ComboBox inside, whose parts a using file replaces (`box.background`) |
| `activated` | signal | signal | A theme was picked (`onActivated`); it has already set `Look.theme` |

## navbar

`Navbar`

```qml
Navbar {
    width: 360
    title: t`Acme`
    ground: Look.base200
    ink: Look.baseContent
    padding: 16
    font.pixelSize: 20
    end: [Button { text: t`Sign in`; color: "primary"; size: "md" }]
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | `base` is the page's ground with a line under it; another colour fills the bar |
| `ground` | color | property | The bar's fill |
| `ink` | color | property | The title, and the colour to give what is put on it |
| `line` | color | property | The line under a plain bar |
| `padding` | number | property | The space before the start and after the end |
| `radius` | number | property | The bar's corners |
| `font` | font | property | The title's type (`font.pixelSize: 22`) |
| `title` | text | property | The name of the site or app at its start |
| `label` | text | property | What a screen reader calls the bar (the title unless given) |
| `start` | part | part | What goes at its start, before the title |
| `center` | part | part | What goes in its centre; it gives way first |
| `end` | part | part | What goes at its end |

## menu

`Menu`, `MenuLink`, `MenuTitle`, `MenuGroup`

```qml
Menu {
    label: t`Mail`
    ground: Look.base200
    radius: 4
    spacing: 6
    MenuTitle { text: t`Mail`; color: Look.muted; font.size: 14 }
    MenuLink { text: t`Inbox`; iconName: "inbox"; current: true; ground: Look.primary; ink: Look.primaryContent; radius: 999 }
    MenuGroup { text: t`Labels`; line: Look.base300; MenuLink { text: t`Work` } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `size` | choice (`L.Size`) | variant | The size of every link in it |
| `horizontal` | bool | variant | Along a row instead of down a column |
| `boxed` | bool | variant | Drawn on a box, or bare on what it lies on |
| `compact` | bool | variant | Only icons, their text in a tooltip |
| `ground` | color | property | The box's fill |
| `radius` | number | property | The box's corners |
| `padding` | number | property | The space inside the box |
| `spacing` | number | property | The gap between the links |
| `label` | text | property | What a screen reader calls the list |
| `content` | part | part | Its MenuTitle, MenuLink and MenuGroup items, or any item of the app's (its children) |
| `MenuLink.ground` | color | property | A link's fill (lit while current); hover and press follow it |
| `MenuLink.ink` | color | property | A link's text and icon |
| `MenuLink.radius` | number | property | A link's corners |
| `MenuLink.padding` | number | property | The space at a link's ends and between its icon and text |
| `MenuLink.font` | font | property | A link's type (`font.weight: Font.Bold`) |
| `MenuLink.color` | choice (`L.Color`) | variant | The look's colour a current link is lit in |
| `MenuLink.iconName` | icon | property | A Lucide icon before a link's text |
| `MenuLink.trailing` | text | property | A count or a key at a link's end |
| `MenuLink.background` | part | part | A link's plate, replaced whole |
| `MenuLink.contentItem` | part | part | A link's icon, text and count, replaced whole |
| `MenuLink.clicked` | signal | signal | A link was followed (`onClicked`) |
| `MenuTitle.color` | color | property | A title's colour (it is a Text: `font` and `leftPadding` too) |
| `MenuGroup.ground` | color | property | A group title's fill; hover and press follow it |
| `MenuGroup.ink` | color | property | A group title's text and icon |
| `MenuGroup.line` | color | property | The rule its open links hang from |
| `MenuGroup.panelGround` | color | property | The panel it opens along a row |
| `MenuGroup.radius` | number | property | A group title's corners |
| `MenuGroup.padding` | number | property | The space at a group title's ends, and its links' indent |
| `MenuGroup.font` | font | property | A group title's type |

## sidebar

`Sidebar`

```qml
Sidebar {
    id: side
    label: t`Workspace`
    height: 200
    ground: Look.base200
    line: Look.base300
    full: 220
    padding: 12
    spacing: 16
    Menu {
        label: t`Platform`
        MenuLink { text: t`Home`; iconName: "house"; current: true }
        MenuLink { text: t`Inbox`; iconName: "inbox" }
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `ground` | color | property | Its fill beside the page (none on a phone, where it is a sheet) |
| `line` | color | property | The line it meets the page by |
| `full` | number | property | Its width expanded |
| `rail` | number | property | Its width as a rail of icons |
| `padding` | number | property | The space around what it holds |
| `spacing` | number | property | The gap between its menus |
| `expanded` | bool | property | Expanded, or narrowed to a rail of icons; `toggle()` flips it |
| `mobile` | bool | property | A sheet from the left instead of a column (narrower than 768 until set) |
| `label` | text | property | What a screen reader calls it |
| `header` | part | part | What goes above its menus |
| `footer` | part | part | What goes at its foot |

## menubar

`Menubar`, `MenubarMenu`

```qml
Menubar {
    label: t`Application`
    ground: Look.base200
    line: Look.base300
    radius: 0
    padding: 8
    MenubarMenu {
        title: t`File`
        ink: Look.ink("primary", 4.5)
        font.weight: Font.DemiBold
        DropdownItem { text: t`New file` }
    }
    MenubarMenu { title: t`Edit`; DropdownItem { text: t`Undo` } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `ground` | color | property | The bar's fill |
| `line` | color | property | The bar's edge |
| `radius` | number | property | The bar's corners |
| `padding` | number | property | The space before the first title and after the last |
| `spacing` | number | property | The gap between titles |
| `size` | choice: `xs`, `sm`, `md`, `lg`, `xl` | variant | How large its titles are |
| `label` | text | property | What a screen reader calls the bar |
| `MenubarMenu.ground` | color | property | A title's fill at rest; open, hover and press move it toward its ink |
| `MenubarMenu.ink` | color | property | A title's text |
| `MenubarMenu.radius` | number | property | A title's corners |
| `MenubarMenu.padding` | number | property | The space either side of a title |
| `MenubarMenu.font` | font | property | A title's type (`font.weight: Font.DemiBold`) |
| `MenubarMenu.menu` | part | part | The DropdownMenu a title opens, to set a knob of it (`menu.width: 240`) |

## navigation-menu

`NavigationMenu`, `NavigationItem`, `NavigationLink`

```qml
NavigationMenu {
    label: t`Main`
    spacing: 8
    NavigationItem {
        title: t`Docs`
        ink: Look.ink("primary", 4.5)
        radius: 999
        columns: 2
        panelWidth: 520
        NavigationLink { text: t`Introduction`; description: t`What it is and how it fits.`; muted: Look.muted }
        NavigationLink { text: t`Installation`; description: t`How to add it to an app.` }
    }
    MenuLink { text: t`Pricing` }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `spacing` | number | property | The gap between its titles |
| `size` | choice: `xs`, `sm`, `md`, `lg`, `xl` | variant | How large its titles are |
| `label` | text | property | What a screen reader calls it |
| `NavigationItem.ground` | color | property | A title's fill at rest; open, hover and press move it toward its ink |
| `NavigationItem.ink` | color | property | A title's text |
| `NavigationItem.muted` | color | property | A title's chevron |
| `NavigationItem.radius` | number | property | A title's corners |
| `NavigationItem.padding` | number | property | The space either side of a title |
| `NavigationItem.font` | font | property | A title's type (`font.weight: Font.DemiBold`) |
| `NavigationItem.spacing` | number | property | The gap between the links in its panel |
| `NavigationItem.panelWidth` | number | property | How wide its panel is |
| `NavigationItem.columns` | number | property | How many columns its panel lays its links in |
| `NavigationItem.panel` | part | part | The Popover it opens, to set a knob of it (`panel.padding: 16`) |
| `NavigationLink.ground` | color | property | A link's fill at rest; hover and press move it toward its ink |
| `NavigationLink.ink` | color | property | A link's title and icon |
| `NavigationLink.muted` | color | property | A link's line about where it leads |
| `NavigationLink.radius` | number | property | A link's corners |
| `NavigationLink.padding` | number | property | The space inside a link |
| `NavigationLink.font` | font | property | A link's title type; its line is a pixel smaller |
| `NavigationLink.iconName` | icon | property | A Lucide icon before the text |
| `NavigationLink.description` | text | property | A line about where it leads |

## dock

`Dock`, `DockItem`

```qml
Dock {
    width: 240
    label: t`Main`
    model: [t`Home`, t`Inbox`, t`Settings`]
    icons: ["house", "inbox", "settings"]
    ground: Look.base200
    line: Look.shade(Look.base200, Look.baseContent, 0.2)
    ink: Look.baseContent
    mark: Look.baseContent
    muted: Look.reach(Look.mix(Look.base200, Look.baseContent, 0.6), Look.baseContent, [Look.base200], 4.5)
    onActivated: index => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The current place's text and line; `base` is the text's own |
| `size` | choice: `xs`, `sm`, `md`, `lg`, `xl` | variant | How tall the bar is and how large its places |
| `ground` | color | property | The bar's fill |
| `line` | color | property | The line along its top |
| `ink` | color | property | The current place's text and icon |
| `mark` | color | property | The line under the current place's icon |
| `muted` | color | property | The other places' text and icons |
| `font` | font | property | The labels' type; the current one is DemiBold |
| `model` | text | property | The places' labels |
| `icons` | icon | property | A Lucide icon for each place |
| `label` | text | property | What a screen reader calls the bar |
| `delegate` | part | part | Draws a place, a DockItem for each label until set; it is given `modelData` and `index` and calls `activated(index)` |
| `activated` | signal | signal | The user chose the place at `index` |

## footer

`Footer`, `FooterColumn`, `FooterLink`

```qml
Footer {
    width: 360
    label: t`Site`
    brand: [Text { text: t`Acme Industries`; color: Look.baseContent; font.pixelSize: 16 }]
    note: t`© 2026 Acme Industries`
    font.pixelSize: 15
    ground: Look.base200
    ink: Look.baseContent
    padding: 20
    FooterColumn {
        title: t`Company`
        font.pixelSize: 14
        FooterLink { text: t`About us` }
        FooterLink { text: t`Jobs` }
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | `base` is the second ground; another colour fills it |
| `ground` | color | property | Its fill |
| `ink` | color | property | Its text and links |
| `line` | color | property | The rule over the note |
| `padding` | number | property | The space around it all |
| `spacing` | number | property | The gap between its columns, and under the brand |
| `font` | font | property | The note's type |
| `centered` | bool | property | Everything in the middle, for a short footer |
| `breakpoint` | number | property | Below this width the columns stand one under another |
| `note` | text | property | A line under it all: the copyright |
| `label` | text | property | What a screen reader calls it |
| `brand` | part | part | What stands first: a logo, the site's name, a line about it |
| `FooterColumn.font` | font | property | A column's title type |
| `FooterColumn.spacing` | number | property | The gap under a column's title |
| `FooterColumn.linkSpacing` | number | property | The gap between a column's links |
| `FooterLink.font` | font | property | A link's type |

## hero

`Hero`

```qml
Hero {
    width: 360
    title: t`Hello there`
    description: t`Make something people love.`
    ground: Look.base200
    ink: Look.baseContent
    padding: 24
    font.pixelSize: 32
    actions: [Button { text: t`Get started`; color: "primary" }]
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | `base` is the second ground; another colour fills it |
| `ground` | color | property | Its fill |
| `ink` | color | property | Its title and line |
| `shade` | color | property | The shade over a backdrop |
| `padding` | number | property | The space around it |
| `spacing` | number | property | The gap between the figure and the text |
| `radius` | number | property | Its own corners |
| `figureRadius` | number | property | The figure's corners |
| `font` | font | property | The title's type (`font.pixelSize: 56`) |
| `title` | text | property | The title |
| `description` | text | property | A line or two under the title |
| `actions` | part | part | What to do next, under the text |
| `figure` | text | property | A picture beside the text (a url) |
| `figureAlt` | text | property | What the figure shows, for a screen reader |
| `figureSide` | choice: `start`, `end` | property | Which side the figure stands on |
| `backdrop` | text | property | A picture behind everything, under the shade (a url) |
| `breakpoint` | number | property | Below this width a figure stands over the text |
| `minimumHeight` | number | property | The least it is tall |

## carousel

`Carousel`

```qml
Carousel {
    id: slides
    label: t`Featured`
    width: 320; height: 180
    radius: 0
    dotsGround: Look.neutral
    dotsInk: Look.neutralContent
    previousButton.color: "primary"
    nextButton.color: "primary"
    Rectangle { fill: Look.primary; Text { anchors.centerIn: parent; text: t`One`; color: Look.primaryContent; font.pixelSize: 28 } }
    Rectangle { fill: Look.secondary; Text { anchors.centerIn: parent; text: t`Two`; color: Look.secondaryContent; font.pixelSize: 28 } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `ground` | color | property | Its fill behind the slides |
| `radius` | number | property | Its corners |
| `dotsGround` | color | property | The pill the dots stand on |
| `dotsInk` | color | property | The dots |
| `size` | choice: `xs`, `sm`, `md`, `lg`, `xl` | variant | How large its arrows are |
| `arrows` | bool | property | The previous and next buttons at its sides |
| `dots` | bool | property | The dots under it |
| `loop` | bool | property | After the last slide comes the first again |
| `interval` | number | property | How long a slide stays before the next comes by itself, in ms; 0 keeps it |
| `label` | text | property | What a screen reader calls it |
| `previousButton` | part | part | The previous arrow's Button, to set a knob of (`previousButton.color: "primary"`) |
| `nextButton` | part | part | The next arrow's Button, to set a knob of |
| `delegate` | part | part | Draws a dot; it is given `index`, reads `currentIndex` and sets it |

## scroll-area

`ScrollArea`, `ScrollAreaBar`

```qml
ScrollArea {
    label: t`Tags`
    width: 200; height: 120
    bordered: true
    radius: 4
    ink: Look.ink("primary", 3)
    thickness: 8
    Column { padding: 8; spacing: 4; Repeater { model: 50; Text { text: `v1.2.0-beta.${index}`; color: Look.baseContent; font.pixelSize: 14 } } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `bordered` | bool | property | A line around it, on the base's ground |
| `ground` | color | property | Its fill (the base's while bordered, none otherwise) |
| `line` | color | property | The line around it while bordered |
| `radius` | number | property | Its corners |
| `ink` | color | property | What the bars' thumbs are a tint of |
| `thickness` | number | property | How thick the bars are |
| `showing` | choice: `hover`, `scroll`, `always` | property | When its bars show |
| `label` | text | property | What a screen reader calls it |
| `verticalBar` | part | part | The vertical ScrollAreaBar, to set a knob of (`verticalBar.ground: "#eeeeee"`) |
| `horizontalBar` | part | part | The horizontal ScrollAreaBar, to set a knob of |
| `ScrollAreaBar.ground` | color | property | A bar's track |
| `ScrollAreaBar.radius` | number | property | A bar's thumb corners |

## mockup

`MockupBrowser`, `MockupCode`, `MockupPhone`, `MockupWindow`, `WindowDots`

```qml
Column {
    spacing: 16
    MockupBrowser {
        address: "ljos.dev"; width: 260; height: 120
        ground: Look.base200; line: Look.base300; field: Look.base100; radius: 4; font.weight: Font.Bold; font.pixelSize: 15
    }
    MockupCode {
        code: "mise run dev"; prefix: "$"; color: "neutral"
        ground: Look.neutral; ink: Look.neutralContent; padding: 16; font.pixelSize: 15
    }
    MockupPhone { ground: Look.neutral; shell: Look.base300; bezel: 14; radius: 36 }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `bordered` | bool | variant | Browser and window: framed with a line, or flat on a darker ground |
| `titled` | bool | variant | Window: shows its label in the title bar |
| `color` | choice (`L.Color`) | variant | Code and phone: the look colour its ground takes |
| `highlightColor` | choice (`L.Color`) | variant | Code: the colour of the highlighted lines |
| `numbered` | bool | variant | Code: numbers in front of each line |
| `ground` | color | property | The frame's fill; the phone's screen |
| `ink` | color | property | The address, title or code text; the phone's text |
| `line` | color | property | The frame's edge and the rule under the bar |
| `field` | color | property | Browser: the address field's fill |
| `dots` | color | property | The three dots in the bar |
| `shell` | color | property | Phone: the case round the screen |
| `radius` | number | property | The frame's corners |
| `padding` | number | property | Space inside the frame's edge |
| `bezel` | number | property | Phone: the case's width round the screen |
| `font` | font | property | The address, title or code's type (`font.pixelSize: 15`) |
| `delegate` | part | part | Code: how one line draws (index, modelData, highlighted) |

## stat

`Stat`, `Stats`

```qml
Stats {
    ground: Look.base200; line: Look.base300; radius: 4
    Stat {
        title: t`Downloads`; value: "31K"; description: t`Jan 1st – Feb 1st`
        color: "primary"; ink: Look.ink("primary", 4.5); padding: 16; font.pixelSize: 40
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | Stat: the value's colour from the look |
| `size` | choice (`L.Size`) | variant | Stat: the value's size and the spacing |
| `trend` | bool | variant | Stat: the description reads as up or down |
| `vertical` | bool | variant | Stats: stacked rather than side by side |
| `iconName` | icon | property | Stat: the glyph at its end |
| `ground` | color | property | Stats: the box's fill |
| `line` | color | property | Stats: the box's edge and the lines between stats |
| `ink` | color | property | Stat: the value |
| `muted` | color | property | Stat: the title and description |
| `radius` | number | property | Stats: the box's corners |
| `padding` | number | property | Stat: space round what it shows |
| `font` | font | property | Stat: the value's type (`font.weight: Font.Black`) |
| `actions` | part | part | Stat: buttons under the value |

## status

`Status`

```qml
Row {
    spacing: 8
    Status { id: online; color: "success"; size: "lg"; pulse: true; ground: Look.success; radius: 2; label: t`Online` }
    Text { Layout.alignment: Align.VCenter; text: t`Online`; color: Look.baseContent; font.pixelSize: 16; Accessible.ignored: true }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The dot's colour from the look |
| `size` | choice (`L.Size`) | variant | How big the dot is |
| `pulse` | bool | variant | A ring pings out of it (breathes with reduced motion) |
| `ground` | color | property | The dot and its ring |
| `radius` | number | property | The dot's corners; half its width is round |
| `label` | text | property | What a screen reader says |

## indicator

`Indicator`

```qml
Indicator {
    horizontal: "end"; vertical: "top"; inset: 4
    mark: Badge { text: "3"; color: "error" }
    Button { text: t`Inbox` }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `horizontal` | choice: `start`, `center`, `end` | variant | Where the mark sits across |
| `vertical` | choice: `top`, `middle`, `bottom` | variant | Where the mark sits down |
| `inset` | number | property | How far in from the corner the mark sits |
| `mark` | part | part | What sits on the corner (a badge, a status) |

## steps

`Steps`

```qml
Steps {
    steps: [t`Plan`, t`Build`, t`Ship`]; current: 1; color: "primary"
    ground: Look.primary; ink: Look.primaryContent; track: Look.base300; dot: 28; font.pixelSize: 13
    onActivated: index => console.log(index)
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The colour of the steps done |
| `vertical` | bool | variant | Steps go down rather than across |
| `navigable` | bool | variant | Steps take the pointer and the keyboard |
| `ground` | color | property | A done step's disc |
| `ink` | color | property | The number or tick on a done step |
| `line` | color | property | The line between done steps |
| `track` | color | property | Discs and lines not reached yet |
| `dot` | number | property | The disc's size |
| `font` | font | property | The labels' type; the current one is at least DemiBold |
| `delegate` | part | part | How one step draws (index, modelData, done, here) |
| `activated` | signal | signal | A step was chosen, with its index |

## timeline

`Timeline`

```qml
Timeline {
    events: [{ time: "1984", title: t`First Mac` }, { time: "1998", title: t`iMac` }]
    color: "primary"; boxed: true
    ground: Look.primary; ink: Look.primaryContent; track: Look.base300; dot: 20; radius: 4; font.pixelSize: 15
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The colour of events done |
| `alternate` | bool | variant | Events take turns at either side of the line |
| `boxed` | bool | variant | Each event's words in a box |
| `ground` | color | property | A done event's marker |
| `ink` | color | property | The tick on a done marker |
| `line` | color | property | The line between done events |
| `track` | color | property | Markers and line not reached yet |
| `dot` | number | property | The marker's size |
| `radius` | number | property | The boxes' corners |
| `font` | font | property | The titles' type |
| `delegate` | part | part | How one event draws (index, modelData) |

## chat-bubble

`ChatBubble`

```qml
ChatBubble {
    side: "end"; author: "Ada"; time: "12:45"; text: t`On my way`
    color: "primary"; ground: Look.primary; ink: Look.primaryContent; radius: 8; padding: 16; font.pixelSize: 15
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `side` | choice: `start`, `end` | variant | Which side it sits on |
| `color` | choice (`L.Color`) | variant | The bubble's colour from the look |
| `tail` | bool | variant | One corner square, pointing at who said it |
| `entering` | bool | variant | Rises in when it first shows |
| `ground` | color | property | The bubble's fill |
| `ink` | color | property | The message |
| `muted` | color | property | The author, time and footer |
| `radius` | number | property | The bubble's corners |
| `padding` | number | property | Space round the message |
| `maximumBubbleWidth` | number | property | How wide the bubble can grow |
| `font` | font | property | The message's type |
| `avatar` | part | part | The picture beside it |

## empty

`Empty`

```qml
Empty {
    iconName: "inbox"; title: t`No messages`; description: t`New mail lands here.`
    actionText: t`Compose`; bordered: true
    ground: Look.base200; line: Look.base300; radius: 4; padding: 24; font.weight: Font.Bold
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The main action's colour |
| `status` | choice: `empty`, `loading`, `error` | variant | Empty, loading or failed |
| `bordered` | bool | variant | Inside a dashed well |
| `iconName` | icon | property | The glyph in the tile |
| `ground` | color | property | The well's fill |
| `line` | color | property | The well's dashed edge |
| `ink` | color | property | The title |
| `muted` | color | property | The description |
| `radius` | number | property | The well's corners |
| `padding` | number | property | Space inside the well |
| `font` | font | property | The title's type |
| `background` | part | part | The well |
| `contentItem` | part | part | What is in it |

## item

`ListRow`, `ItemList`

```qml
ItemList {
    ground: Look.base200; line: Look.base300; radius: 4
    ListRow {
        text: t`Ada Lovelace`; description: t`Analyst`
        ink: Look.baseContent; padding: 12; font.weight: Font.Bold
        actions: Button { text: t`Invite`; size: "md" }
    }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `variant` | choice: `default`, `muted`, `outline` | variant | Row: plain, on a muted ground, or outlined on its own |
| `size` | choice (`L.Size`) | variant | Row: height and type size |
| `interactive` | bool | variant | Row: takes the pointer and shows it |
| `bordered` | bool | variant | List: a box round the rows |
| `ground` | color | property | The row's or the list's fill |
| `ink` | color | property | Row: the title |
| `muted` | color | property | Row: the description |
| `line` | color | property | The row's outline; the list's edge and the lines between rows |
| `radius` | number | property | The corners |
| `padding` | number | property | Row: space above and below; the sides are leftPadding and rightPadding |
| `font` | font | property | Row: the title's type |
| `leading` | part | part | Row: what is at its start (an avatar, a glyph) |
| `actions` | part | part | Row: buttons at its end |
| `background` | part | part | Row: its plate |
| `contentItem` | part | part | Row: what is in it |

## roll

`Roll`

```qml
Roll { text: "128"; color: Look.ink("primary", 4.5); duration: 300; font.pixelSize: 32 }
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | color | property | The text |
| `duration` | number | property | How long a change takes, in milliseconds |
| `align` | choice: `Text.AlignLeft`, `Text.AlignHCenter`, `Text.AlignRight` | property | Where the text sits in its width |
| `font` | font | property | The text's type |

## countdown

`Countdown`

```qml
Countdown { value: 42; digits: 2; label: t`Seconds`; ink: Look.ink("primary", 4.5); font.pixelSize: 48; font.weight: Font.Light }
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The digits' colour from the look |
| `digits` | number | property | At least this many digits, zeros in front |
| `ink` | color | property | The digits |
| `fontSize` | number | property | The digits' size (the font's until font.pixelSize is set) |
| `font` | font | property | The digits' type |

## text-rotate

`TextRotate`

```qml
TextRotate { words: [t`fast`, t`small`, t`yours`]; interval: 1500; ink: Look.ink("primary", 4.5); font.pixelSize: 24; font.weight: Font.Black }
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The words' colour from the look |
| `interval` | number | property | How long each word stays, in milliseconds |
| `running` | bool | property | Moves on by itself |
| `ink` | color | property | The words |
| `fontSize` | number | property | The words' size (the font's until set) |
| `fontWeight` | number | property | The words' weight (the font's until set) |
| `font` | font | property | The words' type |

## diff

`Diff`

```qml
Diff {
    width: 240; height: 135; label: t`Before and after`
    grip: Look.neutral; gripInk: Look.neutralContent; edge: Look.neutral
    before: Rectangle { anchors.fill: parent; fill: Look.base300; Text { x: 12; y: 12; text: t`Before`; color: Look.baseContent; font.pixelSize: 16 } }
    after: Rectangle { anchors.fill: parent; fill: Look.primary; Text { anchors.right: parent.right; anchors.rightMargin: 12; y: 12; text: t`After`; color: Look.primaryContent; font.pixelSize: 16 } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `grip` | color | property | The line and the round grip on it |
| `gripInk` | color | property | The mark on the grip |
| `edge` | color | property | The ring round the grip |
| `before` | part | part | What shows on the start side |
| `after` | part | part | What shows on the end side |

## stack

`Stack`

```qml
Stack {
    width: 320; height: 120; placement: "top"; step: 12
    Card { title: t`Newest` }
    Card { title: t`Older` }
    Card { title: t`Oldest` }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `placement` | choice: `bottom`, `top`, `start`, `end` | property | Which way the ones behind peek out |
| `step` | number | property | How far each one behind peeks out |
| `front` | number | property | Which one is on top |

## aspect-ratio

`AspectRatio`

```qml
AspectRatio {
    width: 240; ratio: 16 / 9; radius: 0
    Rectangle { anchors.fill: parent; fill: Look.primary; Text { anchors.centerIn: parent; text: "16 : 9"; color: Look.primaryContent; font.pixelSize: 22 } }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `ratio` | number | property | Width over height |
| `radius` | number | property | The corners it cuts what it holds to |

## typography

`Heading`, `Paragraph`, `Blockquote`, `InlineCode`

```qml
Column {
    spacing: 12
    Heading { level: 2; text: t`Less, but better`; color: Look.baseContent; font.weight: Font.Black }
    Paragraph { variant: "lead"; text: t`Ten principles.`; color: Look.muted }
    Blockquote { width: 260; text: t`Good design is honest.`; ink: Look.baseContent; line: Look.ink("warning", 3); padding: 16 }
    InlineCode { text: "mise run dev"; ground: Look.base300; ink: Look.baseContent; radius: 0; padding: 6; font.pixelSize: 15 }
}
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `level` | number | property | Heading: how big, 1 the biggest |
| `variant` | choice: `body`, `lead`, `large`, `small`, `muted` | variant | Paragraph: the kind of prose |
| `color` | color | property | Heading and paragraph: the text |
| `ink` | color | property | Quote and code: the words |
| `line` | color | property | Quote: the line down its edge |
| `muted` | color | property | Quote: who said it |
| `ground` | color | property | Code: its fill |
| `radius` | number | property | Code: the corners |
| `padding` | number | property | Quote: space after the line; code: space at its sides |
| `font` | font | property | The type of each (`font.weight: Font.Light`) |

## link

`Link`

```qml
Link { text: t`Read the docs`; href: "https://ljos.dev/docs"; underline: "hover"; ink: Look.ink("primary", 4.5); font.weight: Font.Bold }
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The text's colour from the look |
| `underline` | choice: `always`, `hover` | variant | When the line under it shows |
| `ink` | color | property | The text |
| `fontSize` | number | property | The text's size (the font's until font.pixelSize is set) |
| `font` | font | property | The text's type |
| `clicked` | signal | signal | Pressed, when there is no href to open |
