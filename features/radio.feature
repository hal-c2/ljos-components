# Sources: docs/DESIGN.md (Radio group); daisyUI's radio (https://daisyui.com/components/radio/),
# shadcn/ui's radio group (https://ui.shadcn.com/docs/components/radio-group)
@ljos-only
Feature: Radio group
  A radio group chooses one of a list under a label that names it. A click
  or Space chooses a radio and lets go of the one before, a screen reader
  reads the group and which radio is chosen, and a named theme restyles
  it. A dot grows in; with reduced motion it fades in at its full size.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A group is named by its label and holds its radios
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "group" named "Billing"
    And the "radiobutton" named "Monthly" is inside the "group" named "Billing"
    And the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: A click chooses a radio and lets go of the one before
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          objectName: "root"
          property int chosen: -1
          RadioGroup {
              objectName: "billing"
              width: 200
              label: "Billing"
              model: ["Monthly", "Yearly"]
              currentIndex: 0
              onActivated: (index: int) => parent.chosen = index
          }
      }
      """
    When "Main.qml" is loaded
    And the user clicks the "radiobutton" "Yearly"
    Then the property "currentIndex" of "billing" is 1
    And the property "currentText" of "billing" is "Yearly"
    And the property "chosen" of "root" is 1
    And the "radiobutton" named "Yearly" is checked
    And the "radiobutton" named "Monthly" is not checked

  Scenario: Setting the index moves the choice, after a click too
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { objectName: "billing"; width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.qml" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And the property "currentIndex" of "billing" is set to 0
    Then the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: Space chooses the focused radio
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly"; focus: true }
      }
      """
    When "Main.qml" is loaded
    And the user presses "Space"
    Then the property "checked" of "yearly" is true

  Scenario: The dot grows in
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When "Main.qml" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 50 milliseconds pass
    Then the property "dotScale" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotScale" of "yearly" is 1

  Scenario: With reduced motion the dot fades in at its full size
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 40 milliseconds pass
    Then the property "dotScale" of "yearly" is 1
    And the property "dotOpacity" of "yearly" is at least 0.05
    And the property "dotOpacity" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotOpacity" of "yearly" is 1

  Scenario: A named theme restyles the radio
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Radio { objectName: "yearly"; text: "Yearly"; color: "error"; checked: true }
      }
      """
    When "Main.qml" is loaded
    Then the property "mark" of "yearly" is "#ff627d"
