import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Layout
import "../../components"

// A short article, as one would read it, from the page's heading down.
Column {
    id: article
    readonly property real measure: Math.min(width, 680)
    spacing: 16

    Heading { width: article.measure; level: 1; text: t`The Joke Tax Chronicles` }
    Paragraph {
        width: article.measure
        variant: "lead"
        text: t`Once upon a time, in a far-off land, there was a very lazy king who spent all day lounging on his throne.`
    }
    Heading { width: article.measure; level: 2; text: t`The King's Plan` }
    Paragraph {
        width: article.measure
        text: t`The king thought long and hard, and finally came up with a brilliant plan: he would tax the jokes in the kingdom.`
    }
    Blockquote {
        width: article.measure
        text: t`"After all," he said, "everyone enjoys a good joke, so it's only fair that they should pay for the privilege."`
        source: t`the king`
    }
    Heading { width: article.measure; level: 3; text: t`Setting it up` }
    Flow {
        width: article.measure
        spacing: 6
        Paragraph { text: t`Run`; width: implicitWidth; wrap: Text.NoWrap }
        InlineCode { text: "mise run setup" }
        Paragraph { text: t`once, then`; width: implicitWidth; wrap: Text.NoWrap }
        InlineCode { text: "mise run dev" }
        Paragraph { text: t`to see it.`; width: implicitWidth; wrap: Text.NoWrap }
    }
    Heading { width: article.measure; level: 4; text: t`People stopped telling jokes` }
    Paragraph { width: article.measure; variant: "large"; text: t`Are you absolutely sure?` }
    Paragraph { width: article.measure; variant: "small"; text: t`Email address` }
    Paragraph { width: article.measure; variant: "muted"; text: t`Enter your email address.` }
    Flow {
        width: article.measure
        spacing: 24
        Link { text: t`Read the docs`; color: "primary" }
        Link { text: t`Forgot your password?`; underline: "hover" }
        Link { text: t`Back to the start` }
        Link { text: t`Later`; enabled: false }
    }
}
