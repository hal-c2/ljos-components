# Design

ljos-components is a set of components for Ljós apps that an app copies in
and owns, the way shadcn/ui hands out source rather than a package, drawn
in daisyUI's vocabulary of semantic colours, themes, sizes and variants.
This file says what the set takes from each, how a component is built, and,
for every component either project lists, where it comes from.

## What it takes from shadcn/ui

- **Owned source.** A component is a `.qml` file (and a `.ts` file where it
  has logic) that `tools/add` copies into an app. The app edits it as its
  own; there is no package to upgrade around. Ljós is malleable software, so
  this is also what lets a person or their agent reshape a component in a
  running app: it is just a file of the app.
- **A module the app names.** The set is the module `Ljos.Components`
  (`Ljos/Components/qmldir`), and an app writes `import Ljos.Components`
  beside `import Ljos.Controls`. That is the default, not a claim on the
  name: because the copy is the app's, it may take the module in under its
  own name (`tools/add --module MyApp.Ui` puts it in `MyApp/Ui/`). No
  component names its own module, so a rename touches only the qmldir and
  the app's imports.
- **Variants as properties.** `variant: "outline"`, `size: "sm"`, and no
  subclass per look.
- **Composition.** Bigger parts are built from smaller ones in plain
  QML: a Card holds Buttons, a Dialog holds a Card's parts, a Combobox is an
  Input over a list in a Popover. Slots are `default property alias` and
  named aliases (`actions`).
- **A tool that adds a component.** `tools/add <name> <app dir>` copies the
  component and every file it needs (`registry.json` lists them), so an
  agent and a person add parts the same way.

## What it takes from daisyUI

- **Semantic colour names.** `base-100/200/300`, `base-content`, `primary`,
  `secondary`, `accent`, `neutral`, `info`, `success`, `warning`, `error`,
  each with the `…-content` colour read on it. `Look` (a singleton) holds
  them, and `color: "primary"` picks one.
- **A theme list.** daisyUI's 35 themes, converted once by
  `tools/import-daisyui-themes.py` into `Ljos/Components/themes.ts`. With
  `Look.theme` empty, the look is Ljós's own (Ljos.Design's colours, light or
  dark as the system is, restyled by a `theme.json`). Naming a theme draws
  everything in it.
- **Sizes and styles as simple properties.** Five sizes (`xs` to `xl`, `md`
  by default) and daisyUI's styles (`solid`, `soft`, `outline`, `ghost`,
  `link`), which also cover shadcn's button variants.

## What stays in ljos-ui

The primitives are Ljós's own: Ljos.Controls (focus, keys, pointer,
popups, text editing, a11y roles) and Ljos.Design (colours, motion,
spacing, type). A component here only draws and composes. When one needs
something a primitive does not do (a control, a token, an a11y role, a
focus or popup behaviour), the fix is a branch and PR to ljos-ui, or to
ljos-web for the web runtime. Nothing here patches around a missing
primitive. The parts still to ask for are listed under
[Needs a primitive](#needs-a-primitive).

## How a component is built

- **Ljós dialect.** `import Ljos.Ui`, `Ljos.Core`, `Ljos.Layout`,
  `Ljos.Controls`, `Ljos.Design`. Text in t`` strings. Typed TypeScript for
  logic (`look.ts` for the shared vocabulary).
- **Colours only from `Look`.** A component never names a hex colour.
  Text on a fill is the fill's `…Content`. Text or a line on the base is
  `Look.ink(color, ratio)`: the colour itself where it reaches 4.5:1 (text)
  or 3:1 (a line) on `base-100` and `base-200`, else moved toward
  `base-content` until it does. Every daisyUI theme then stays legible,
  including the pale ones.
- **Look sets the seeds of Ljos.Controls' Theme** (canvas, text, accent,
  radius), so a plain control placed beside a component matches it.
- **Keyboard and screen reader.** Built on the control that already has
  the behaviour (AbstractButton, TextField, Popup …). Each component sets
  `Accessible.role`, a name (its text or label) and a description (a hint,
  an error, "Busy"). The focus ring is `Look.focusRing`, drawn on
  `visualFocus` only.
- **Reduced motion reduces movement and never snaps.** A press still gives
  (PressBehavior shortens it), colours still fade, a spinner breathes
  instead of turning, a sheet fades in place of sliding. Durations come
  from `Motion`.
- **Phone and desktop.** `md` and larger meet a 40 px touch target. `xs`
  is for dense desktop tables. Layouts fill the width they are given.
  Nothing assumes a pointer (hover only adds).
- **Tested by scenarios.** `features/*.feature` in ljos-ui's Gherkin,
  run on ljos-ui by `tools/test`.

## Survey

Where each component of the two lists comes from:

- **Controls**: Ljos.Controls has the behaviour, and the component here
  draws it in the look (a styled variant).
- **Composed**: built here from controls and items Ljós already has.
- **Primitive**: needs something upstream first (see below).
- **Later**: out of the first set, with the reason.

Order of work is order of use, as the brief lists it.

| Component | shadcn/ui | daisyUI | Source | Built on |
|---|---|---|---|---|
| Button | button | button | Controls | AbstractButton; variants, sizes, loading (done) |
| Badge | badge | badge | Composed | Rectangle + Text (done) |
| Card | card | card | Composed | Rectangle, Column; title, description, actions (done) |
| Alert | alert | alert | Composed | AlertMessage role when urgent (done) |
| Input | input, label, field, form | input, label, fieldset, validator | Controls | TextField; label, hint, error (done) |
| Textarea | textarea | textarea | Controls | TextArea (done) |
| Spinner | spinner | loading | Composed | Glyph + RotationAnimation; breathes under reduced motion (done) |
| Select | select, native-select | select | Controls | ComboBox |
| Checkbox | checkbox | checkbox | Controls | CheckBox |
| Switch | switch | toggle | Controls | Switch |
| Radio group | radio-group | radio | Controls | RadioButton + ButtonGroup |
| Tabs | tabs | tab | Controls | TabBar + TabButton |
| Dialog | dialog, alert-dialog | modal | Controls | Dialog |
| Sheet / Drawer | sheet, drawer | drawer | Composed | Popup at an edge; slides, fades under reduced motion |
| Dropdown menu | dropdown-menu, context-menu | dropdown | Controls | Menu, MenuItem, MenuSeparator |
| Tooltip | tooltip | tooltip | Controls | ToolTip |
| Popover | popover, hover-card | dropdown (content) | Controls | Popover |
| Toast | toast, sonner | toast | Composed | Popup in a corner; Notification role (polite) |
| Avatar | avatar | avatar | Composed | Image clipped round, initials fallback |
| Skeleton | skeleton | skeleton | Composed | Rectangle; shimmer, a still tint under reduced motion |
| Progress | progress | progress, radial-progress | Controls | ProgressBar; radial with Shape |
| Table | table, data-table | table | Composed | ListView of Rows; sort in TS; header roles |
| Breadcrumb | breadcrumb | breadcrumbs | Composed | Row of link Buttons |
| Pagination | pagination | pagination, join | Composed | Row of Buttons |
| Accordion | accordion, collapsible | accordion, collapse | Composed | AbstractButton header + height animation |
| Command palette | command | — | Composed | Dialog + Input + ListView, filter in TS |
| Date picker | date-picker, calendar | calendar | Composed | Grid of days, date math in TS, in a Popover |
| Combobox | combobox | — | Composed | Input + ListView in a Popover |
| Separator | separator | divider | Composed | Rectangle; Separator role |
| Kbd | kbd | kbd | Composed | Rectangle + Text |
| Slider | slider | range | Controls | Slider (one thumb); two thumbs need RangeSlider |
| Toggle / Toggle group | toggle, toggle-group | swap | Controls | AbstractButton checkable + ButtonGroup |
| Button group | button-group | join | Composed | Row with shared corners |
| Input group / OTP | input-group, input-otp | otp | Composed | Row of TextFields, focus moves on input |
| File input | — | file-input | Composed | Button + the system's file dialog |
| Rating | — | rating | Composed | Row of checkable star Glyphs; Slider role |
| Steps | — | steps | Composed | Row; current step read as "step N of M" |
| Stat | — | stat | Composed | Column of Texts |
| Indicator / Status | — | indicator, status | Composed | a dot anchored on its target |
| Timeline | — | timeline | Composed | Column with a line |
| Chat bubble | bubble, message | chat | Composed | Rectangle with a tail Shape |
| Empty | empty | — | Controls | EmptyState |
| Item / List | item | list | Composed | ItemDelegate rows |
| Menu / Navbar / Dock / Sidebar / Menubar / Navigation menu | sidebar, menubar, navigation-menu | menu, navbar, dock, megamenu | Composed | Rows and Columns of ghost Buttons; Menu for submenus |
| Footer / Hero | — | footer, hero | Composed | layout only |
| Carousel | carousel | carousel | Controls | SwipeView |
| Scroll area | scroll-area | — | Controls | ScrollView + ScrollBar |
| Countdown / Text rotate | — | countdown, text-rotate | Composed | Text with a number animation; cross-fade under reduced motion |
| Diff | — | diff | Composed | two Items, a dragged divider |
| Stack | — | stack | Composed | Items offset in z |
| Theme controller | — | theme-controller | Composed | a Select of `Look.themes` |
| Mockups (browser, code, phone, window) | — | mockup-* | Composed | frames for demos |
| Filter | — | filter | Composed | Radio group drawn as Buttons |
| FAB | — | fab | Composed | round Button + Menu |
| Aspect ratio | aspect-ratio | — | Composed | an Item whose height follows its width |
| Typography | typography | link | Composed | Text styles from `Typography` |
| Resizable | resizable | — | Primitive | needs SplitView (a splitter role and its keys) |
| Mask | — | mask | Composed | MultiEffect's `maskSource` clips to any shape (as Avatar does) |
| Dash variant | — | `*-dash` | Primitive | needs a dashed Rectangle border |
| Chart | chart | — | Later | a charting set of its own; Shape covers a sparkline |
| Hover 3D / hover gallery / aura | — | hover-3d, hover-gallery, aura | Later | pointer-only effects, nothing for a keyboard or a phone |
| Direction | direction | — | Later | right-to-left is the runtime's, not a component's |
| Code block, attachment, marker, trace, questionnaire, message scroller | (AI blocks) | — | Later | app blocks, after the base set |

## Needs a primitive

To ask of ljos-ui as branch + PR, each with its feature scenario first:

- **A dashed border** on Rectangle (`border.dash`): daisyUI's `dash` style.
  ShapePath already dashes; a Rectangle does not.
- **RangeSlider**: two thumbs, each its own Slider node for a screen
  reader. A two-thumb range composed of two Sliders would read as two
  unrelated values.
- **SplitView** (or a splitter handle): resizable panes, with a splitter
  role and arrow keys.
- **Popups** (found building the overlays): a popup's own Accessible
  name and description reach its node; an alert-dialog role; a tooltip
  that describes its control; a modeless popup (a toast region) that the
  keyboard can reach; `Window.width` on a Popup and its x/y following it.
- **Controls** (found building the form controls): arrow keys in a group
  of radio buttons; a tab reported as selected, with a focus ring after an
  arrow key; a TabBar filled by a Repeater keeping its `currentIndex`.
- **Drawer**: composed here from Popup for now. A Ljos.Controls Drawer
  with the edge swipe and its a11y role would replace it.

## ljos-web

ljos-web runs the same QML in a browser: the compiler and models in wasm,
everything drawn by the DOM. The components use nothing native to one
runtime. The gallery's web screenshots come from ljos-web, and where
ljos-web cannot yet run a component's scenarios, the scenario says so.

## Licences

The theme colours and sizes are daisyUI's (MIT, `LICENSES/daisyui.txt`),
and `themes.ts` carries the notice. Component names, variants and
composition follow shadcn/ui (MIT, `LICENSES/shadcn.txt`). The extra icons
in `glyphs.ts` are Lucide's (ISC, `LICENSES/lucide.txt`). No logos of
either project are used.
