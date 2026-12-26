# Writing a component

What a component in this set is made of, and how to check it. Read
`docs/DESIGN.md` first for why.

## Files

A component `Name`:

- `Ljos/Components/Name.ljos`, with a header comment: what it is, then one
  or two lines of use.
- `Ljos/Components/name.ts` only if it has logic beyond a binding
  (filtering, dates, sorting). Typed, pure functions.
- A line in `Ljos/Components/qmldir` and an entry in `registry.json` (its files
  and the components it `needs`; `look` always). `tools/verify` checks
  both.
- `gallery/demos/Names.ljos`, its demo, in `gallery/demos/qmldir`, and a
  `Section` for it in `gallery/Gallery.ljos`, in the order of the survey.
- `features/name.feature` (or a shared feature for a family).

## Dialect

- `import Ljos.Ui`, `Ljos.Core` (for t`` and `Binding`), `Ljos.Layout`
  (Row, Column, Flow, `Layout.*`), `Ljos.Controls` (the behaviour),
  `Ljos.Design` (`Motion`, `PressBehavior`), `"look.ts" as L`.
- Every user-facing string is a t`` string.
- A Rectangle's colour is `fill`; text wraps with `wrap: Text.WordWrap`.
- In a Row or Column, align a child with `Layout.alignment: Align.VCenter`,
  never anchors.
- `ljos check` must be clean: `ljos check .` at the repository root.

## Look

- Colours only from `Look`: `Look.fill(color)`, `Look.content(color)`
  for text on it, `Look.ink(color, 4.5)` for coloured text on the base
  (3 for a line), `Look.soft(color)`, `Look.shade(fill, ink, t)` for hover
  and press. Never a hex colour in a component.
- Corners: `Look.radiusSelector` (check box, badge), `radiusField`
  (button, input), `radiusBox` (card, dialog). Lines: `Look.border`.
- Properties a component takes, as daisyUI and shadcn name them:
  `color: L.Color` (`"base"` default), `variant: L.Variant`,
  `size: L.Size` (`"md"` default). Measures from `look.ts`
  (`L.fieldHeight(size)` …).

## Adjusting

A using file changes a component without editing it (docs/ADJUSTING.md
lists how, per component). So every component:

- Takes its colours as properties that default to the look:
  `ground` (its fill), `ink` (its text and icons), `line` (its border),
  named so in every component, plain `property color` bound to the
  look's colour for its `color` and `variant`, never `readonly`. Hover,
  press and the like are derived from them, readonly, so a set colour
  keeps its states.
- Takes its corners as `radius` (bound to `Look.radius*`), the space
  inside as `padding`, its type as `font` (a Control's own `padding` and
  `font`, which its parts read; a Rectangle-rooted one declares them),
  and its icon as `iconName` where it draws one.
- Lets a part be replaced whole: a Control's `background`, `contentItem`
  and `indicator`; for a part it repeats (a row, an item, a cell) a
  `delegate: Component` that defaults to its own, with the same
  properties given to it (`modelData`, `index`, and the state it draws).
- Says what happens as signals (`clicked`, `accepted`, `activated` …),
  and exposes the state a handler needs.
- Lists these as its `knobs` in registry.json; `tools/adjusting` writes
  docs/ADJUSTING.md from them, ljos.dev makes live controls of them,
  and a scenario under its feature's "Rule: A using file changes …"
  sets the knobs and reads them back. Where it is several types, a knob
  only some of them have names them in `on`: ljos.dev sets a knob without
  `on` on the example's outermost block, and a type without the property
  would not change. `tools/verify` holds this.
- Shows its `example` (registry.json) as it is by default: what it holds
  and says, never a colour or measure knob of its own (`ground`,
  `radius`, `padding` …). ljos.dev starts its live controls from the
  example, so a set knob there would read as the default; the look and
  Ljos.Controls' Theme decide those, light and dark, and a reader adjusts
  from them. `tools/verify` holds this.

## Behaviour

- Build on the Ljos.Controls control that already has the behaviour
  (AbstractButton, CheckBox, Switch, ComboBox, Popup, Dialog, Menu,
  ToolTip, TabBar …), and only draw it. Missing behaviour goes upstream as
  an ljos-ui PR (`docs/DESIGN.md`, Needs a primitive), never worked
  around here.
- `Accessible.role`, `Accessible.name` (its text or label) and
  `Accessible.description` (hint, error, state) on every component.
- A component around the control that takes the focus (Input's TextField)
  names that control `L.firstName(root.Accessible.name, root.label,
  root.placeholder)`: a using file names it as it names anything, and a
  field that draws no label can still be named. Its root sets
  `Accessible.ignored: true`, or a screen reader reads the name twice, and
  a placeholder that became the name is left out of the description.
- The focus ring is `Look.focusRing`, drawn while `visualFocus`.
- Motion: durations from `Motion`. Under `Motion.reduced` movement gets
  shorter or becomes a fade; never jump to the end state. Expose what the
  component is doing as a readonly property when a scenario needs to see
  it (`Spinner.turning`, `Status.breathing`).
- What moves without end draws no oftener than it must, and nothing while
  it cannot be seen: `SpinnerClock` steps every spinner from one timer,
  which runs only while one of them turns. A scenario holds it to that
  (`the application woke at most …`, `has nothing scheduled`).
- `md` and larger meet a 40 px touch target. Lay out to the width given
  (Flow for rows of things), so the gallery reads at 390 px.
- It asks for a width of its own (`implicitWidth`), never for the one it
  was given: a layout that stretched it must be able to make it narrower
  again. Parts one under another that are each `width: root.width` stand
  in a `FullColumn`, not a Column; `features/full-column.feature` holds
  the components built so to it.

## Checking

```sh
ljos check .                            # dialect and types, 0 errors
tools/verify                            # registry and qmldir
LJOS_UI=<ljos-ui checkout> tools/icons  # every icon named has a drawing
tools/icons-test                        # after a change to tools/icons
features-lint features                  # the scenarios' own rules
LJOS_UI=<ljos-ui checkout> tools/test features/name.feature
LJOS_UI=<ljos-ui checkout> JOBS=4 tools/test   # all of them, four files at once
```

`features-lint` is ljos-ui's (`cargo build -p ljos_bdd --bin
features-lint`). It holds a file in a scenario to 25 lines: give a longer
one's parts files of their own beside it, or split the scenario.

CI runs all of these on every pull request (`.github/workflows/ci.yml`), with
the `ljos` of the ljos-ui commit `.github/ljos-ui.sha` names. A component
that needs something newer moves that pin in the same pull request, to a
commit of ljos-ui's main; the run then builds ljos-ui, which takes a
quarter of an hour, and the runs after it reuse the programs.

Scenarios are in ljos-ui's Gherkin (its `features/README.md` lists the
steps). A file starts with a `# Sources:` comment, is tagged `@ljos-only`,
and its Background stages the components:

```gherkin
  Background:
    Given the files of the directory "../Ljos"
```

so a scenario's `Main.ljos` says `import Ljos.Components`, as an app does.
A component never names its own module (no `import Ljos.Components`
inside `Ljos/Components/`): it finds the others beside it, wherever the
app keeps the release (under an `--alias` too). Check what a
person and a screen reader get: a click, a key (`Space`, `Return`, `Tab`,
`Escape`), the accessibility tree (`Then the accessibility tree has a
"button" named "Save"`), a description, and reduced motion.

Look at the component as well: render the gallery and open the picture.

```sh
ljos render . --entry gallery/Main.ljos --size 1440x900 --out shot.png
```
