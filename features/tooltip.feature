# Sources: docs/DESIGN.md (Tooltip); daisyUI's tooltip (https://daisyui.com/components/tooltip/),
# shadcn/ui's tooltip (https://ui.shadcn.com/docs/components/tooltip)
@ljos-only
Feature: Tooltip
  A tooltip shows what a control does once the pointer has rested on it,
  or the keyboard has come to it, for its delay. It is read as a tooltip
  with its text, goes when the pointer or the keyboard leaves, shows on
  the side it is given, and only fades with reduced motion.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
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
    When "Main.ljos" is loaded
    And the user moves the pointer to 170, 160
    And 200 milliseconds pass
    Then the property "shown" of "tip" is false
    When 500 milliseconds pass
    Then the property "shown" of "tip" is true
    And the accessibility tree has a "tooltip" named "Save the file"

  Scenario: It goes when the pointer leaves
    When "Main.ljos" is loaded
    And the user moves the pointer to 170, 160
    And 700 milliseconds pass
    And the user moves the pointer to 380, 380
    And 100 milliseconds pass
    Then the property "shown" of "tip" is false

  Scenario: The keyboard coming to the control shows it too
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And 700 milliseconds pass
    Then the property "shown" of "tip" is true
    When the user presses "Tab"
    And 100 milliseconds pass
    Then the property "shown" of "tip" is false

  Scenario: Escape dismisses it until the keyboard comes to the control again
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And 700 milliseconds pass
    Then the property "shown" of "tip" is true
    When the user presses "Escape"
    And 1000 milliseconds pass
    Then the property "shown" of "tip" is false
    When the user presses "Shift+Tab"
    And the user presses "Tab"
    And 700 milliseconds pass
    Then the property "shown" of "tip" is true

  Scenario: It shows above the control, or on the side it is given
    When "Main.ljos" is loaded
    And the user moves the pointer to 170, 160
    And 700 milliseconds pass
    Then the property "y" of "note" is within 4 of -32
    When the property "side" of "tip" is set to "bottom"
    And 200 milliseconds pass
    Then the property "y" of "note" is at least 30

  Scenario: It slides a little out from the control as it shows
    When "Main.ljos" is loaded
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
    And "Main.ljos" is loaded
    And the property "delay" of "tip" is set to 100
    And the user moves the pointer to 170, 160
    And 140 milliseconds pass
    Then the property "sliding" of "tip" is false
    And the property "shift" of "note" is 0
    And the property "opacity" of "note" is not 1
    When 300 milliseconds pass
    Then the property "opacity" of "note" is 1

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "ground" of "tip" is "#09090b"

  Rule: A using file changes how a tooltip looks without an edit to it

    Scenario: A tooltip takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Button {
                x: 100; y: 100; text: "Copy"
                Tooltip {
                    objectName: "tip"; text: "Copy the link"
                    ground: "#0e7c66"; ink: "#ffffff"; radius: 0; padding: 12; font.pixelSize: 18
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "note" is "#0e7c66"
      And the property "background.radius" of "note" is 0
      And the property "topPadding" of "note" is 12
      And the property "leftPadding" of "note" is 16
      And the property "contentItem.color" of "note" is "#ffffff"
      And the property "contentItem.font.pixelSize" of "note" is 18
