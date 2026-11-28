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
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { width: 600; label: "Checkout"; steps: ["Register", "Choose plan", "Purchase"]; current: 1 }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "list" named "Checkout"
    And the "listitem" named "Register" is inside the "list" named "Checkout"
    And the "listitem" named "Register" is described as "Step 1 of 3, done"
    And the "listitem" named "Choose plan" is described as "Step 2 of 3, current"
    And the "listitem" named "Purchase" is described as "Step 3 of 3"
    And the accessibility tree has no "button" named "Register"

  Scenario: A step one may go back to presses as a button and says which
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user clicks the "button" "Register"
    Then the property "at" of "root" is 0
    And the "button" named "Choose plan" is described as "Step 2 of 3"
    And the "button" named "Register" is described as "Step 1 of 3, current"

  Scenario: The line to the next step fills as one moves on
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 0 }
      }
      """
    When "Main.qml" is loaded
    And the property "current" of "s" is set to 1
    And 60 milliseconds pass
    Then the property "lineShown" of "s-1" is at least 0.05
    And the property "lineShown" of "s-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "lineShown" of "s-1" is 1
    And the property "lineShown" of "s-2" is 0

  Scenario: With reduced motion the line fades in where it is, never snaps
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Steps { objectName: "s"; width: 600; steps: ["One", "Two", "Three"]; current: 0 }
      }
      """
    When "Main.qml" is loaded
    And the application sets the system setting "reduced motion" to true
    And the property "current" of "s" is set to 1
    And 60 milliseconds pass
    Then the property "lineShown" of "s-1" is 1
    And the property "lineOpacity" of "s-1" is at least 0.01
    And the property "lineOpacity" of "s-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "lineOpacity" of "s-1" is 1

  Scenario: A named theme colours the dots
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    Then the property "mark" of "s" is "#00d390"
