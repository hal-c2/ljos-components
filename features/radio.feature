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
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Billing"
    And the "radiobutton" named "Monthly" is inside the "group" named "Billing"
    And the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: A click chooses a radio and lets go of the one before
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    Then the property "currentIndex" of "billing" is 1
    And the property "currentText" of "billing" is "Yearly"
    And the property "chosen" of "root" is 1
    And the "radiobutton" named "Yearly" is checked
    And the "radiobutton" named "Monthly" is not checked

  Scenario: Setting the index moves the choice, after a click too
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { objectName: "billing"; width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And the property "currentIndex" of "billing" is set to 0
    Then the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: Space chooses the focused radio
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly"; focus: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    Then the property "checked" of "yearly" is true

  Scenario: The dot grows in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 50 milliseconds pass
    Then the property "dotScale" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotScale" of "yearly" is 1

  Scenario: With reduced motion the dot fades in at its full size
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 40 milliseconds pass
    Then the property "dotScale" of "yearly" is 1
    And the property "dotOpacity" of "yearly" is at least 0.05
    And the property "dotOpacity" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotOpacity" of "yearly" is 1

  Scenario: Side by side with no width given, the choices are one line
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; label: "Size"; model: ["Small", "Medium", "Extra large"]; horizontal: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "children.1.children.1.y" of "size" is 0
    And the property "children.1.children.2.y" of "size" is 0
    And the property "children.1.children.2.x" of "size" is at least 120
    And the property "width" of "size" is at least 200

  Scenario: Side by side, the choices wrap where the width given is too small
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; width: 130; label: "Size"; model: ["Small", "Medium", "Extra large"]; horizontal: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "size" is 130
    And the property "children.1.children.2.x" of "size" is 0
    And the property "children.1.children.2.y" of "size" is at least 20

  Scenario: One under another with no width given, the choices are as wide as the widest
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; model: ["S", "Extra large"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "size" is at least 80
    And the property "children.1.children.1.y" of "size" is at least 20

  Scenario: A named theme restyles the radio
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the property "mark" of "yearly" is "#ff627d"

  Rule: A using file changes how a radio looks without an edit to it

    Scenario: A radio takes its own colours and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Column {
            width: 300; height: 200
            Radio {
                objectName: "off"; text: "Off"
                ground: "#fff8e7"; line: "#123456"; ink: "#0e7c66"; font.pixelSize: 18
            }
            Radio { objectName: "on"; text: "On"; checked: true; mark: "#0e7c66" }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "indicator.fill" of "off" is "#fff8e7"
      And the property "indicator.border.color" of "off" is "#123456"
      And the property "contentItem.color" of "off" is "#0e7c66"
      And the property "contentItem.font.pixelSize" of "off" is 18
      And the property "indicator.border.color" of "on" is "#0e7c66"
      And the property "indicator.children.0.fill" of "on" is "#0e7c66"

    Scenario: A group's choices are drawn by the app's own delegate
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            RadioGroup {
                objectName: "plan"; width: 300; label: "Plan"; model: ["Monthly", "Yearly"]; currentIndex: 1
                font.pixelSize: 18
                delegate: Text {
                    required property string modelData
                    required property int index
                    property bool chosen: false
                    text: (chosen ? "* " : "") + modelData
                }
            }
            RadioGroup { objectName: "sized"; width: 300; model: ["A"]; font.pixelSize: 18 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.1.children.1.text" of "plan" is "* Yearly"
      And the property "children.1.children.0.text" of "plan" is "Monthly"
      And the property "children.1.children.0.font.pixelSize" of "sized" is 18
