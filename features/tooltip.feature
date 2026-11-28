# Sources: docs/DESIGN.md (Tooltip); daisyUI's tooltip (https://daisyui.com/components/tooltip/),
# shadcn/ui's tooltip (https://ui.shadcn.com/docs/components/tooltip)
@ljos-only
Feature: Tooltip
  A tooltip shows what a control does once the pointer has rested on it,
  or the keyboard has come to it, for its delay. It is read as a tooltip
  with its text, goes when the pointer or the keyboard leaves, shows on
  the side it is given, and only fades with reduced motion.

  Background:
    Given the files of the directory "../components"
    And the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import "components"

      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Button { objectName: "first"; text: "First"; focus: true }
          Button {
              objectName: "save"
              x: 150; y: 150
              text: "Save"
              Tooltip { id: tip; objectName: "tip"; text: "Save the file" }
          }
      }
      """

  Scenario: Resting the pointer on the control shows it after its delay, read as a tooltip
    When "Main.qml" is loaded
    And the user moves the pointer to 170, 160
    And 200 milliseconds pass
    Then the property "shown" of "tip" is false
    When 500 milliseconds pass
    Then the property "shown" of "tip" is true
    And the accessibility tree has a "tooltip" named "Save the file"

  Scenario: It goes when the pointer leaves
    When "Main.qml" is loaded
    And the user moves the pointer to 170, 160
    And 700 milliseconds pass
    And the user moves the pointer to 380, 380
    And 100 milliseconds pass
    Then the property "shown" of "tip" is false

  Scenario: The keyboard coming to the control shows it too
    When "Main.qml" is loaded
    And the user presses "Tab"
    And 700 milliseconds pass
    Then the property "shown" of "tip" is true
    When the user presses "Tab"
    And 100 milliseconds pass
    Then the property "shown" of "tip" is false

  Scenario: It shows above the control, or on the side it is given
    When "Main.qml" is loaded
    And the user moves the pointer to 170, 160
    And 700 milliseconds pass
    Then the property "y" of "note" is within 4 of -32
    When the property "side" of "tip" is set to "bottom"
    And 200 milliseconds pass
    Then the property "y" of "note" is at least 30

  Scenario: It slides a little out from the control as it shows
    When "Main.qml" is loaded
    And the property "delay" of "tip" is set to 100
    And the user moves the pointer to 170, 160
    And 140 milliseconds pass
    Then the property "sliding" of "tip" is true
    And the property "shift" of "note" is not 0
    When 300 milliseconds pass
    Then the property "shift" of "note" is 0
    And the property "opacity" of "note" is 1

  Scenario: With reduced motion it only fades
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    And the property "delay" of "tip" is set to 100
    And the user moves the pointer to 170, 160
    And 140 milliseconds pass
    Then the property "sliding" of "tip" is false
    And the property "shift" of "note" is 0
    And the property "opacity" of "note" is not 1
    When 300 milliseconds pass
    Then the property "opacity" of "note" is 1

  Scenario: A named theme restyles it
    When "Main.qml" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "ground" of "tip" is "#09090b"
