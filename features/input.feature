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
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Input { label: "Email"; hint: "We never share it." }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "textinput" named "Email"
    And the "textinput" named "Email" is described as "We never share it."

  Scenario: An error replaces the hint
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user clicks the "textinput" "Email"
    And the user types "ann"
    Then the property "invalid" of "email" is true
    And the "textinput" named "Email" is described as "An email has an @."
    When the user types "@example.com"
    Then the property "invalid" of "email" is false
    And the "textinput" named "Email" is described as "We never share it."

  Scenario: Return in an input is its accepted signal
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user clicks the "textinput" "Name"
    And the user types "Ann"
    And the user presses "Return"
    Then the property "sent" of "root" is "Ann"

  Scenario: A text area is named by its label and keeps new lines
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Textarea { objectName: "notes"; label: "Notes" }
      }
      """
    When "Main.qml" is loaded
    And the user clicks the "multilinetextinput" "Notes"
    And the user types "one"
    And the user presses "Return"
    And the user types "two"
    Then the property "text" of "notes" is "one\ntwo"
