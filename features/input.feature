# Sources: docs/DESIGN.md (Input, Textarea); daisyUI's input and textarea
# (https://daisyui.com/components/input/), shadcn/ui's input, textarea, label and form
# (https://ui.shadcn.com/docs/components/input)
@ljos-only
Feature: Input and Textarea
  A field is named by its label, described by its hint, and while it has
  an error a screen reader reads the error in the hint's place.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: The label names the field and the hint describes it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Input { label: "Email"; hint: "We never share it." }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "textinput" named "Email"
    And the "textinput" named "Email" is described as "We never share it."

  Scenario Outline: <type> without a label is named by the name set on it, or by its placeholder
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          <type> { objectName: "f"; <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "<role>" named "<name>"
    And the "<role>" named "<name>" is described as ""
    And the accessibility tree has no "group" named "<name>"
    And the design audit does not report "a11y-unnamed-interactive"

    Examples:
      | type     | role               | given                                                  | name         |
      | Input    | textinput          | Accessible.name: "Search"                              | Search       |
      | Input    | textinput          | placeholder: "Find a file"                             | Find a file  |
      | Input    | textinput          | Accessible.name: "Search"; placeholder: "Find a file"  | Search       |
      | Input    | textinput          | Accessible.name: "Work email"; label: "Email"          | Work email   |
      | Input    | textinput          | label: "Email"; placeholder: "you@example.com"         | Email        |
      | Textarea | multilinetextinput | Accessible.name: "Message"                             | Message      |
      | Textarea | multilinetextinput | placeholder: "Say something"                           | Say something |
      | Textarea | multilinetextinput | Accessible.name: "Message"; label: "Text"              | Message      |

  Scenario Outline: <type> with no name of any kind is still an error
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          <type> { objectName: "f"; hint: "Up to you" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "<role>" named ""
    And the design audit reports "a11y-unnamed-interactive"

    Examples:
      | type     | role               |
      | Input    | textinput          |
      | Textarea | multilinetextinput |

  Scenario: An error replaces the hint
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Input {
              objectName: "email"
              label: "Email"
              hint: "We never share it."
              error: text.indexOf("@") < 0 ? "An email has an @." : ""
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Email"
    And the user types "ann"
    Then the property "invalid" of "email" is true
    And the "textinput" named "Email" is described as "An email has an @."
    When the user types "@example.com"
    Then the property "invalid" of "email" is false
    And the "textinput" named "Email" is described as "We never share it."

  Scenario: Return in an input is its accepted signal
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          objectName: "root"
          property string sent: ""
          Input { id: name; label: "Name"; onAccepted: parent.sent = name.text }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Name"
    And the user types "Ann"
    And the user presses "Return"
    Then the property "sent" of "root" is "Ann"

  Scenario: A text area is named by its label and keeps new lines
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Textarea { objectName: "notes"; label: "Notes" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "multilinetextinput" "Notes"
    And the user types "one"
    And the user presses "Return"
    And the user types "two"
    Then the property "text" of "notes" is "one\ntwo"

  Rule: A using file changes how an input or a text area looks without an edit to it

    Scenario: An input takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Input {
                objectName: "email"; label: "Email"; text: "a@b.is"
                ground: "#fff8e7"; ink: "#0e7c66"; line: "#123456"
                radius: 0; padding: 20; font.pixelSize: 18; font.family: "Serif"
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "field.background.fill" of "email" is "#fff8e7"
      And the property "field.background.border.color" of "email" is "#123456"
      And the property "field.background.radius" of "email" is 0
      And the property "field.color" of "email" is "#0e7c66"
      And the property "field.leftPadding" of "email" is 20
      And the property "field.rightPadding" of "email" is 20
      And the property "field.font.pixelSize" of "email" is 18
      And the property "field.font.family" of "email" is "Serif"
      And the property "children.0.children.0.font.family" of "email" is "Serif"

    Scenario: An input's field edge is replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Input { objectName: "own"; label: "Own"; background: Rectangle { fill: "#123456" } }
        }
        """
      When "Main.ljos" is loaded
      Then the property "field.background.fill" of "own" is "#123456"

    Scenario: A text area takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Textarea {
                objectName: "note"; label: "Note"; text: "Hi"
                ground: "#fff8e7"; ink: "#0e7c66"; line: "#123456"
                radius: 0; padding: 20; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "field.background.fill" of "note" is "#fff8e7"
      And the property "field.background.border.color" of "note" is "#123456"
      And the property "field.background.radius" of "note" is 0
      And the property "field.color" of "note" is "#0e7c66"
      And the property "field.topPadding" of "note" is 20
      And the property "field.font.pixelSize" of "note" is 18
