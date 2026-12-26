# ljos-components

Components for [Ljós](https://github.com/hal-c2/ljos-ui) apps: buttons,
fields, cards, alerts, and the dialogs, menus and pickers that follow,
drawn in [daisyUI](https://daisyui.com)'s vocabulary of semantic colours,
themes, sizes and variants. It is one module, `Ljos.Components`, that an
app imports as it imports `Ljos.Controls`, at a version it names.

```qml
import Ljos.Ui
import Ljos.Components

Card {
    title: t`Storage`
    description: t`3.2 GB of 5 GB used.`
    actions: [
        Button { text: t`Later`; variant: "ghost" },
        Button { text: t`Upgrade`; color: "primary" }
    ]
}
```

## Get it

The module is the directory `Ljos/Components/` of a tagged release
(`v0.1.0`, …; `registry.json` says which this checkout is). An app keeps
that directory as it was released, and moves to another version by
taking that version's directory in its place.

- **A native app** (`ljos run`, `ljos check`, `ljos render`, `ljos test`):
  the release's `Ljos/Components/` anywhere under the app's directory.
  Ljós finds a module by the `qmldir` that names it, wherever it is.

  ```sh
  curl -L https://github.com/hal-c2/ljos-components/archive/refs/tags/v0.1.0.tar.gz \
    | tar -xz --strip-components=1 ljos-components-0.1.0/Ljos/Components
  ```

  An app that keeps the repository as a git submodule at a tag instead
  keeps it outside its QML and names the module's directory:
  `ljos run ui/Main.ljos --alias Ljos.Components=vendor/ljos-components/Ljos/Components`.
  A Rust app puts the release's `Ljos/Components/` under one of its
  `App::qml_dirs`.
- **On the web** ([ljos-web](https://github.com/hal-c2/ljos-web)): the
  same directory in the site's bundle, and the module in its
  `ljos-site.json`:
  `{ "module": "Ljos.Components", "qmldir": "Ljos/Components/qmldir" }`
  (`web/ljos-site.json` here does that for the gallery).
- **In Ljós Studio**: open the app's folder with the directory in it;
  Studio reads it as part of the project.

## Change how they look

Each component is changed from the file that uses it, with no edit to
the component: its colour, variant and size, its own colours and
measures (`ground`, `ink`, `radius`, `padding`, `font`), a part replaced
whole (`background`, `contentItem`, a `delegate`), the theme for
everything (`Look.theme`), and its signals for behaviour.

```qml
Button {
    text: t`Book`
    ground: "#0e7c66"          // its own fill; hover and press follow it
    radius: 999
    padding: 20
    font.weight: Font.Bold
}
```

`docs/ADJUSTING.md` lists, for every component, what can be changed and
how. Something that can only be changed by editing a component is a bug
here: say so in an issue.

## Themes

`Look` holds every colour a component draws with, under daisyUI's names
(`base-100`, `primary`, `error-content` …). With `Look.theme` empty a
component wears Ljós's own look: light or dark as the system is, restyled
by the app's `theme.json`. Name one of daisyUI's 35 themes to draw
everything in it:

```qml
Binding { target: Look; property: "theme"; value: "synthwave" }
```

A plain control of Ljos.Controls beside the components follows the look too.

## What every component does

- Colours from the look only, with text kept legible (4.5:1) in every
  theme.
- Keyboard and screen reader: a role, a name and a description; a focus
  ring for the keyboard only.
- Reduced motion reduces movement and never snaps: a sheet fades in
  place of sliding. What moves without end stands still: a spinner does.
- A spinner draws ten times a second, however many there are, and not at
  all while it is hidden or the application is not in use.
- Sizes `xs` to `xl`, with `md` and up meeting a touch target on a phone.

`docs/DESIGN.md` has the design and the plan for each component in both
lists. `docs/CONVENTIONS.md` has the rules for writing one.

## The gallery

`gallery/` is one app showing every component in every theme:

```sh
ljos run gallery/Main.ljos
```

`screenshots/` holds it light and dark at 1440 and 390 pixels wide,
natively and on the web.

### On the web

[ljos-web](https://github.com/hal-c2/ljos-web) builds the same gallery
into a static site. `web/` is its entry (`web/Main.ljos`, the gallery
filling the browser's window) and the fixed part of its `ljos-site.json`;
`tools/web` puts `web/`, `gallery/` and `Ljos/Components/` in a bundle beside
the site, lists every file in the manifest and has ljos-web build it:

```sh
# once, in a checkout of ljos-web: pnpm install, mise run build:compiler
LJOS_WEB=path/to/ljos-web tools/web --out site            # prints where it is
LJOS_WEB=path/to/ljos-web tools/web --out site --serve    # http://127.0.0.1:4173/
```

The page takes its theme from its address: `?theme=dark`,
`?theme=cupcake`, or none for Ljós's own look. `QMLC` names the compiler
when it is not the checkout's `target/debug/qmlc`.

### Screenshots

```sh
LJOS=path/to/ljos LJOS_WEB=path/to/ljos-web tools/screenshots
```

writes `screenshots/{native,web}-{light,dark}-{1440,390}.png`: native
through `ljos render`, web through Playwright's Chromium from ljos-web's
`node_modules`. `--only native` needs no ljos-web. Each picture is the
whole gallery, trimmed with Pillow: native is rendered in overlapping
pages and stitched (`PAGE`, `EDGE`, `PAGES`), web is one full page from a
window `HEIGHT_1440` or `HEIGHT_390` px tall (`tools/screenshots --help`).

## Tests

`features/` holds Gherkin scenarios in ljos-ui's vocabulary. They run on a
ljos-ui checkout:

```sh
LJOS_UI=path/to/ljos-ui tools/test                 # every feature
LJOS_UI=path/to/ljos-ui tools/test features/button.feature
tools/verify                                       # registry.json matches Ljos/Components/
LJOS_UI=path/to/ljos-ui tools/icons                # every icon named has a drawing
tools/icons-test                                   # the ways to name one that it reads
```

## Credits and licences

MIT (`LICENSE`). This set builds on the work of others, under their own
licences:

- **shadcn/ui** (MIT, `LICENSES/shadcn.txt`): the components' names,
  variants and composition.
- **daisyUI** (MIT, `LICENSES/daisyui.txt`): the semantic colour names,
  sizes and styles, and the 35 themes in `Ljos/Components/themes.ts`,
  converted from daisyUI's own files by `tools/import-daisyui-themes.py`.
- **Lucide** (ISC, `LICENSES/lucide.txt`): the icons in
  `Ljos/Components/glyphs.ts`, converted by `tools/import-lucide.py`.

ljos-components is not affiliated with shadcn/ui, daisyUI or Lucide.
