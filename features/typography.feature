# Sources: docs/DESIGN.md (Typography); shadcn/ui's typography (https://ui.shadcn.com/docs/components/typography); daisyUI's link (https://daisyui.com/components/link/)
@ljos-only
Feature: Typography
  Text set from the design's type scale: headings at four levels,
  paragraphs in five kinds, a block quote with a line down its start, a bit
  of code in among words, and a link. Each says to a screen reader what it
  is. A link is pressed with the pointer, Enter or Space, and its line can
  show only while the pointer or the keyboard is on it. A named theme
  colours them. Nothing moves, so there is no reduced motion to change it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: Headings take their size from their level and read as headings
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Heading { objectName: "h1"; width: 400; level: 1; text: "The Joke Tax" }
          Heading { objectName: "h2"; y: 60; width: 400; level: 2; text: "The People" }
          Heading { objectName: "h3"; y: 120; width: 400; level: 3; text: "The Plan" }
          Heading { objectName: "h4"; y: 160; width: 400; level: 4; text: "People stopped" }
          Heading { objectName: "h9"; y: 200; width: 400; level: 9; text: "Too deep" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "heading" named "The Joke Tax"
    And the accessibility tree has a "heading" named "People stopped"
    And the property "font.pixelSize" of "h1" is 35
    And the property "font.pixelSize" of "h2" is 24
    And the property "font.pixelSize" of "h3" is 20
    And the property "font.pixelSize" of "h4" is 17
    And the property "font.pixelSize" of "h9" is 17

  Scenario: A paragraph wraps at its width, in the kind it is given
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          Paragraph { objectName: "body"; width: 200; text: "The king thought long and hard, and finally came up with a brilliant plan." }
          Paragraph { objectName: "lead"; y: 120; width: 400; variant: "lead"; text: "A modal dialog." }
          Paragraph { objectName: "small"; y: 160; width: 400; variant: "small"; text: "Email address" }
          Paragraph { objectName: "muted"; y: 200; width: 400; variant: "muted"; text: "Enter your email address." }
          property color quiet: Look.muted
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "paragraph" named "Email address"
    And the property "lineCount" of "body" is at least 3
    And the property "font.pixelSize" of "body" is 14
    And the property "font.pixelSize" of "lead" is 17
    And the property "font.pixelSize" of "small" is 12
    And the property "quiet" of "lead" is true
    And the property "quiet" of "muted" is true
    And the property "quiet" of "body" is false

  Scenario: A block quote has its line on the start side, the end side when mirrored
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          Blockquote { width: 300; text: "Everyone enjoys a good joke."; source: "the jester" }
          Blockquote {
              y: 200; width: 300; text: "Everyone enjoys a good joke."
              LayoutMirroring.enabled: true
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "blockquote" named "Everyone enjoys a good joke. the jester"
    And the pixel at 1, 10 of the window is "#eeeeee"
    And the pixel at 298, 10 of the window is not "#eeeeee"
    And the pixel at 298, 210 of the window is "#eeeeee"
    And the pixel at 1, 210 of the window is not "#eeeeee"

  Scenario: Code among words reads as its text on a faint ground
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          InlineCode { text: "mise run setup" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "mise run setup"
    And the pixel at 2, 2 of the window is "#efefef"

  Scenario: A link reads as a link and presses with the pointer, Enter and Space
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property int opened: 0
          Link { x: 20; y: 20; text: "Read the docs"; onClicked: root.opened += 1 }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "link" named "Read the docs"
    When the user presses "Tab"
    And the user presses "Return"
    Then the property "opened" of "root" is 1
    When the user presses "Space"
    Then the property "opened" of "root" is 2
    When the user clicks the "link" "Read the docs"
    Then the property "opened" of "root" is 3

  Scenario: A hover link's line shows only while the pointer or the keyboard is on it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Link { objectName: "hover"; x: 20; y: 20; text: "Forgot your password?"; underline: "hover" }
          Link { objectName: "always"; x: 20; y: 100; text: "Always" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "underlined" of "always" is true
    And the property "underlined" of "hover" is false
    When the user moves the pointer to 40, 28
    Then the property "underlined" of "hover" is true
    When the user moves the pointer to 300, 300
    Then the property "underlined" of "hover" is false
    When the user presses "Tab"
    Then the property "activeFocus" of "hover" is true
    And the property "underlined" of "hover" is true

  Scenario: A link that is not enabled does not press
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property int opened: 0
          Link { x: 20; y: 20; text: "Later"; enabled: false; onClicked: root.opened += 1 }
      }
      """
    When "Main.ljos" is loaded
    And the user presses the pointer at 30, 28
    And the user releases the pointer at 30, 28
    Then the property "opened" of "root" is 0

  Scenario: A named theme colours them
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Heading { objectName: "h"; text: "Title" }
          Link { objectName: "l"; y: 60; text: "Go"; color: "success" }
          Link { objectName: "b"; y: 100; text: "Back" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "color" of "h" is "#ecf9ff"
    And the property "ink" of "l" is "#00d390"
    And the property "ink" of "b" is "#ecf9ff"

  Rule: A using file changes how text looks without an edit to it

    Scenario: Headings, paragraphs, quotes, code and links take their own colours, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Item {
            width: 600; height: 600
            Column {
                width: 500
                Heading { objectName: "h"; text: "Title"; color: "#123456"; font.weight: Font.Light }
                Paragraph { objectName: "p"; text: "Body"; color: "#234567"; font.pixelSize: 19 }
                Blockquote {
                    objectName: "q"; width: 500; text: "Quote"; source: "Ada"
                    ink: "#112233"; line: "#aa5500"; muted: "#776655"; padding: 12; font.pixelSize: 20
                }
                InlineCode { objectName: "c"; text: "npm"; ground: "#002b36"; ink: "#93a1a1"; radius: 0; padding: 8; font.pixelSize: 18 }
                Link { objectName: "l"; text: "Docs"; ink: "#0e7c66"; font.weight: Font.Bold; font.pixelSize: 20 }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "color" of "h" is "#123456"
      And the property "font.weight" of "h" is 300
      And the property "color" of "p" is "#234567"
      And the property "font.pixelSize" of "p" is 19
      And the property "fill" of "q-bar" is "#aa5500"
      And the property "color" of "q-words" is "#112233"
      And the property "x" of "q-words" is 12
      And the property "font.pixelSize" of "q-words" is 20
      And the property "color" of "q-source" is "#776655"
      And the property "fill" of "c" is "#002b36"
      And the property "radius" of "c" is 0
      And the property "children.0.color" of "c" is "#93a1a1"
      And the property "children.0.x" of "c" is 8
      And the property "children.0.font.pixelSize" of "c" is 18
      And the property "contentItem.color" of "l" is "#0e7c66"
      And the property "contentItem.font.weight" of "l" is 700
      And the property "contentItem.font.pixelSize" of "l" is 20
