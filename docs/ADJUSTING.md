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

## mockup

`MockupBrowser`, `MockupCode`, `MockupPhone`, `MockupWindow`, `WindowDots`

```qml
Column {
    spacing: 16
    MockupBrowser {
        address: "ljos.dev"; width: 420; height: 200
        ground: "#fff8e6"; line: "#e0c9a6"; field: "#ffffff"; radius: 4; font.weight: Font.Bold
    }
    MockupCode {
        code: "mise run dev"; prefix: "$"; color: "neutral"
        ground: "#002b36"; ink: "#93a1a1"; padding: 16; font.pixelSize: 15
    }
    MockupPhone { ground: "#101820"; shell: "#333333"; bezel: 14; radius: 36 }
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
    ground: "#fff8e6"; line: "#e0c9a6"; radius: 4
    Stat {
        title: t`Downloads`; value: "31K"; description: t`Jan 1st – Feb 1st`
        color: "primary"; ink: "#0e7c66"; padding: 16; font.pixelSize: 40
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
Status { color: "success"; size: "lg"; pulse: true; ground: "#0e7c66"; radius: 2; label: t`Online` }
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
    ground: "#0e7c66"; ink: "#ffffff"; track: "#e0e0e0"; dot: 28; font.pixelSize: 13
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
    ground: "#0e7c66"; ink: "#ffffff"; track: "#e0e0e0"; dot: 20; radius: 4; font.pixelSize: 15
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
    color: "primary"; ground: "#0e7c66"; ink: "#ffffff"; radius: 8; padding: 16; font.pixelSize: 15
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
    ground: "#fff8e6"; line: "#e0c9a6"; radius: 4; padding: 24; font.weight: Font.Bold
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
    ground: "#fff8e6"; line: "#e0c9a6"; radius: 4
    ListRow {
        text: t`Ada Lovelace`; description: t`Analyst`
        ink: "#3d2b1f"; padding: 12; font.weight: Font.Bold
        actions: Button { text: t`Invite`; size: "sm" }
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
Roll { text: `${seconds}`; color: "#0e7c66"; duration: 300; font.pixelSize: 32 }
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
Countdown { value: 42; digits: 2; label: t`Seconds`; ink: "#0e7c66"; font.pixelSize: 48; font.weight: Font.Light }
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
TextRotate { words: [t`fast`, t`small`, t`yours`]; interval: 1500; ink: "#0e7c66"; font.pixelSize: 24; font.weight: Font.Black }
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
    width: 480; height: 270; label: t`Before and after`
    grip: "#101820"; gripInk: "#ffffff"; edge: "#101820"
    before: Rectangle { anchors.fill: parent; fill: "#e0c9a6" }
    after: Rectangle { anchors.fill: parent; fill: "#0e7c66" }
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
AspectRatio { width: 320; ratio: 16 / 9; radius: 12; Image { anchors.fill: parent; source: url("photo.jpg") } }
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
    Heading { level: 2; text: t`Less, but better`; color: "#3d2b1f"; font.weight: Font.Black }
    Paragraph { variant: "lead"; text: t`Ten principles.`; color: "#6b5a4b" }
    Blockquote { width: 400; text: t`Good design is honest.`; ink: "#3d2b1f"; line: "#b5651d"; padding: 16 }
    InlineCode { text: "mise run dev"; ground: "#002b36"; ink: "#93a1a1"; radius: 0; padding: 6 }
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
Link { text: t`Read the docs`; href: "https://ljos.dev/docs"; underline: "hover"; ink: "#0e7c66"; font.weight: Font.Bold }
```

| Knob | Takes | How | What it changes |
|---|---|---|---|
| `color` | choice (`L.Color`) | variant | The text's colour from the look |
| `underline` | choice: `always`, `hover` | variant | When the line under it shows |
| `ink` | color | property | The text |
| `fontSize` | number | property | The text's size (the font's until font.pixelSize is set) |
| `font` | font | property | The text's type |
| `clicked` | signal | signal | Pressed, when there is no href to open |
