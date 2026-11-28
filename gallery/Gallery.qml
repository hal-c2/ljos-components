// Every component in every theme: a bar with the theme's picker over one
// section a component, each section its demo from demos/. A new component
// adds its demo there and one Section here.
import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import Ljos.Controls
import "../components"
import "demos"

Rectangle {
    id: gallery

    // A theme of Look.themes, or empty for Ljós's own look.
    property string theme: ""
    readonly property bool narrow: width < 640
    readonly property real gutter: narrow ? 16 : 40

    fill: Look.base100
    property Binding pick: Binding { target: Look; property: "theme"; value: gallery.theme }

    Rectangle {
        id: bar
        width: gallery.width
        height: 64
        fill: Look.base200
        z: 1

        Text {
            x: gallery.gutter
            anchors.verticalCenter: parent.verticalCenter
            text: t`Components`
            color: Look.baseContent
            font.size: 18
            font.weight: Font.DemiBold
            Accessible.role: Accessible.Heading
            Accessible.name: text
        }
        ComboBox {
            id: picker
            objectName: "theme"
            anchors.right: parent.right
            anchors.rightMargin: gallery.gutter
            anchors.verticalCenter: parent.verticalCenter
            width: gallery.narrow ? 150 : 200
            model: [t`Ljós`].concat(Look.themes)
            currentIndex: Math.max(0, Look.themes.indexOf(gallery.theme) + 1)
            onActivated: (index: int) => gallery.theme = index === 0 ? "" : Look.themes[index - 1] ?? ""
            Accessible.name: t`Theme`
        }
        Rectangle { y: parent.height - 1; width: parent.width; height: 1; fill: Look.base300 }
    }

    Flickable {
        anchors.fill: parent
        anchors.topMargin: bar.height
        contentHeight: sections.height + 2 * gallery.gutter
        clip: true

        Column {
            id: sections
            x: gallery.gutter
            y: gallery.gutter
            width: gallery.width - 2 * gallery.gutter
            spacing: 40

            Section { width: sections.width; title: t`Button`; summary: t`Nine colours, five variants, five sizes, an icon and a busy state.`
                Buttons { width: sections.width } }
            Section { width: sections.width; title: t`Badge`; summary: t`A count or a status beside something.`
                Badges { width: sections.width } }
            Section { width: sections.width; title: t`Card`; summary: t`A title, a description, what it holds and its actions.`
                Cards { width: sections.width } }
            Section { width: sections.width; title: t`Alert`; summary: t`Errors and warnings interrupt a screen reader; the rest wait.`
                Alerts { width: sections.width } }
            Section { width: sections.width; title: t`Input and Textarea`; summary: t`A label that names the field, a hint, an error in its place.`
                Fields { width: sections.width } }
            Section { width: sections.width; title: t`Spinner`; summary: t`Turns; with reduced motion it breathes instead.`
                Spinners { width: sections.width } }
            Section { width: sections.width; title: t`Select`; summary: t`One of a list, with a label, a hint and an error, as a field has.`
                Selects { width: sections.width } }
            Section { width: sections.width; title: t`Checkbox`; summary: t`Ticked, not, or partly; the tick grows in, or fades in with reduced motion.`
                Checkboxes { width: sections.width } }
            Section { width: sections.width; title: t`Switch`; summary: t`On or off; with reduced motion the knob fades from end to end instead of sliding.`
                Switches { width: sections.width } }
            Section { width: sections.width; title: t`Radio group`; summary: t`One of a list under a label that names the group.`
                Radios { width: sections.width } }
            Section { width: sections.width; title: t`Tabs`; summary: t`Border, lift and box; the mark slides, or with reduced motion fades from tab to tab.`
                TabStrips { width: sections.width } }
            Section { width: sections.width; title: t`Dialog`; summary: t`Escape closes it and the keyboard comes back; an alert dialog asks before what cannot be undone.`
                Dialogs { width: sections.width } }
            Section { width: sections.width; title: t`Sheet`; summary: t`Slides in from an edge; with reduced motion it fades in where it stops.`
                Sheets { width: sections.width } }
            Section { width: sections.width; title: t`Dropdown menu`; summary: t`Arrow keys along the rows, Return runs one, a check where a row toggles.`
                Menus { width: sections.width } }
            Section { width: sections.width; title: t`Tooltip`; summary: t`Shows once the pointer rests or the keyboard arrives; with reduced motion it only fades.`
                Tooltips { width: sections.width } }
            Section { width: sections.width; title: t`Popover`; summary: t`Opens beside its control, and on the other side where there is no room.`
                Popovers { width: sections.width } }
            Section { width: sections.width; title: t`Toast`; summary: t`Short notices in a corner that go by themselves, and wait while you read them.`
                Toasts { width: sections.width } }
            Section { width: sections.width; title: t`Avatar`; summary: t`A picture cut to its shape, or the initials; a ring, a status and a group that counts the rest.`
                Avatars { width: sections.width } }
            Section { width: sections.width; title: t`Skeleton`; summary: t`Stands in while something loads; a light sweeps across it, or with reduced motion it is a still tint.`
                Skeletons { width: sections.width } }
            Section { width: sections.width; title: t`Progress`; summary: t`A bar and a ring; a new value eases in, or with reduced motion the part that changes fades.`
                ProgressBars { width: sections.width } }
            Section { width: sections.width; title: t`Stat`; summary: t`A figure, what it is and how it moved; side by side in one box, or stacked on a phone.`
                StatRows { width: sections.width } }
            Section { width: sections.width; title: t`Indicator and Status`; summary: t`A dot that says how something is, and a mark on the corner of what it marks; a pulsing dot breathes in place with reduced motion.`
                Indicators { width: sections.width } }
            Section { width: sections.width; title: t`Steps`; summary: t`Where one is in a process: numbered dots joined by a line, done ones ticked, across or down.`
                StepRows { width: sections.width } }
            Section { width: sections.width; title: t`Timeline`; summary: t`Things in the order they happened: a marker each on a line, when beside what, on one side or by turns.`
                Timelines { width: sections.width } }
            Section { width: sections.width; title: t`Chat bubble`; summary: t`One message of a conversation: a bubble with a tail toward who said it, the author and time above.`
                ChatBubbles { width: sections.width } }
            Section { width: sections.width; title: t`Empty`; summary: t`Where a view has nothing to show yet: an icon in a tile, a title, why, and at most two actions.`
                Empties { width: sections.width } }
            Section { width: sections.width; title: t`Item and list`; summary: t`A row of a list: something first, a title over a line, actions at the end; rows in a list with lines between.`
                ListRows { width: sections.width } }
            Section { width: sections.width; title: t`Countdown and text rotate`; summary: t`A number whose changing digits roll to the next, and words that take turns in one place; with reduced motion they fade where they are.`
                Countdowns { width: sections.width } }
            Section { width: sections.width; title: t`Diff`; summary: t`Two versions laid over each other with a line between; drag it, or the arrow keys, to show more of either.`
                Diffs { width: sections.width } }
            Section { width: sections.width; title: t`Stack`; summary: t`Things laid one on another, the first on top and two behind peeking out toward a side; what is on top takes the pointer.`
                Stacks { width: sections.width } }
            Section { width: sections.width; title: t`Aspect ratio`; summary: t`Something kept to a shape: its height follows its width, so a picture keeps its shape as the room changes.`
                AspectRatios { width: sections.width } }
            Section { width: sections.width; title: t`Typography`; summary: t`Headings at four levels, paragraphs in five kinds, a quote, code among words and links, all from the design's type scale.`
                Typographies { width: sections.width } }
        }
    }
}
