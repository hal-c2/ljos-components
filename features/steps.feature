# Sources: docs/DESIGN.md (Steps); daisyUI's steps (https://daisyui.com/components/steps/)
@ljos-only
Feature: Steps
  Steps say where one is in a process: a screen reader reads a list of the
  steps, each said as which of how many it is and whether it is done or
  current. Steps one may go back to are buttons that say which was pressed.
  When the process moves on the line to the new step fills; with reduced
  motion it fades in where it is. A named theme colours the dots.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the list of steps and where one is
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { width: 600; label: "Checkout"; steps: ["Register", "Choose plan", "Purchase"]; current: 1 }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "list" named "Checkout"
    And the "listitem" named "Register" is inside the "list" named "Checkout"
    And the "listitem" named "Register" is described as "Step 1 of 3, done"
    And the "listitem" named "Choose plan" is described as "Step 2 of 3, current"
    And the "listitem" named "Purchase" is described as "Step 3 of 3"
    And the accessibility tree has no "button" named "Register"

  Scenario: A step one may go back to presses as a button and says which
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 600; height: 200
          property int at: 2
          Steps {
              width: 600; label: "Checkout"; navigable: true
              steps: ["Register", "Choose plan", "Purchase"]
              current: root.at
              onActivated: index => root.at = index
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Register"
    Then the property "at" of "root" is 0
    And the "button" named "Choose plan" is described as "Step 2 of 3"
    And the "button" named "Register" is described as "Step 1 of 3, current"

  Scenario: The line to the next step fills as one moves on
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 0 }
      }
      """
    When "Main.ljos" is loaded
    And the property "current" of "s" is set to 1
    And 60 milliseconds pass
    Then the property "lineShown" of "s-1" is at least 0.05
    And the property "lineShown" of "s-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "lineShown" of "s-1" is 1
    And the property "lineShown" of "s-2" is 0

  Scenario: With reduced motion the line fades in where it is, never snaps
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 0 }
      }
      """
    When "Main.ljos" is loaded
    And the application sets the system setting "reduced motion" to true
    And the property "current" of "s" is set to 1
    And 60 milliseconds pass
    Then the property "lineShown" of "s-1" is 1
    And the property "lineOpacity" of "s-1" is at least 0.01
    And the property "lineOpacity" of "s-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "lineOpacity" of "s-1" is 1

  Scenario: A named theme colours the dots
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 600; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Steps { objectName: "s"; width: 600; color: "success"; steps: ["One", "Two"]; current: 1 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "s" is "#00d390"

  Rule: A using file changes how steps look without an edit to them

    Scenario: Steps take their own colours, dot and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 700; height: 200
            Steps {
                objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 1
                ground: "#0e7c66"; ink: "#ffffee"; line: "#aa5500"; track: "#dddddd"
                dot: 40; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "contentItem.children.0.fill" of "s-0" is "#0e7c66"
      And the property "contentItem.children.0.border.color" of "s-0" is "#aa5500"
      And the property "contentItem.children.0.width" of "s-0" is 40
      And the property "contentItem.children.0.children.1.color" of "s-0" is "#ffffee"
      And the property "contentItem.children.0.children.0.color" of "s-1" is "#ffffee"
      And the property "contentItem.children.0.fill" of "s-2" is "#dddddd"
      And the property "contentItem.children.1.font.pixelSize" of "s-1" is 18

    Scenario: A step is replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 700; height: 200
            Steps {
                id: steps
                objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 1
                delegate: Component {
                    Rectangle {
                        required property int index
                        required property string modelData
                        objectName: "mine-" + index
                        width: 100; height: 40
                        property bool done: index < steps.current
                        property string says: modelData
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "done" of "mine-0" is true
      And the property "done" of "mine-2" is false
      And the property "says" of "mine-1" is "Two"
