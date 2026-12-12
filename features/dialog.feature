# Sources: docs/DESIGN.md (Dialog); daisyUI's modal (https://daisyui.com/components/modal/),
# shadcn/ui's dialog and alert dialog (https://ui.shadcn.com/docs/components/dialog,
# https://ui.shadcn.com/docs/components/alert-dialog)
@ljos-only
Feature: Dialog
  A dialog opens over a shade with the keyboard inside it, is read as a
  dialog named by its title and described by its description, closes on
  Escape or an action, and gives the keyboard back to what opened it. An
  alert dialog does not close on a press outside it.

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
          property string log: ""
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Button { objectName: "open"; text: "Delete"; color: "error"; focus: true; onClicked: d.open() }
          Dialog {
              id: d
              objectName: "d"
              title: "Delete the project?"
              description: "Its files go with it."
              onAccepted: root.log += "accepted;"
              onRejected: root.log += "rejected;"
              actions: [
                  Button { text: "Cancel"; variant: "ghost"; onClicked: d.reject() },
                  Button { text: "Delete it"; color: "error"; onClicked: d.accept() }
              ]
          }
      }
      """

  Scenario: Opened, it is a dialog named by its title, with the keyboard inside it
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 400 milliseconds pass
    Then the property "visible" of "d" is true
    And the accessibility tree has a "dialog" named "Delete the project?"
    And the "button" named "Delete it" is inside the "dialog" named "Delete the project?"
    And the property "activeFocus" of "open" is false

  Scenario: Escape closes it and the keyboard goes back to what opened it
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 400 milliseconds pass
    And the user presses "Escape"
    And 100 milliseconds pass
    Then the property "visible" of "d" is false
    And the property "log" of "root" is "rejected;"
    And the accessibility tree's focus is the "button" named "Delete"

  Scenario: An action closes it
    When "Main.ljos" is loaded
    And the method "open" of "d" is called
    And 400 milliseconds pass
    And the user clicks the "button" "Delete it"
    And 100 milliseconds pass
    Then the property "visible" of "d" is false
    And the property "log" of "root" is "accepted;"

  Scenario: A press outside closes a dialog
    When "Main.ljos" is loaded
    And the method "open" of "d" is called
    And 400 milliseconds pass
    And the user presses the pointer at 4, 4
    And the user releases the pointer at 4, 4
    And 100 milliseconds pass
    Then the property "visible" of "d" is false

  Scenario: A press outside leaves an alert dialog open, and Escape still closes it
    When "Main.ljos" is loaded
    And the property "alert" of "d" is set to true
    And the method "open" of "d" is called
    And 400 milliseconds pass
    And the user presses the pointer at 4, 4
    And the user releases the pointer at 4, 4
    And 100 milliseconds pass
    Then the property "visible" of "d" is true
    When the user presses "Escape"
    And 100 milliseconds pass
    Then the property "visible" of "d" is false

  Scenario: It grows a little as it fades in
    When "Main.ljos" is loaded
    And the method "open" of "d" is called
    And 60 milliseconds pass
    Then the property "zooming" of "d" is true
    And the property "scale" of "d" is not 1
    And the property "opacity" of "d" is not 1
    When 400 milliseconds pass
    Then the property "scale" of "d" is 1
    And the property "opacity" of "d" is 1

  Scenario: With reduced motion it does not grow, and still fades in
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the method "open" of "d" is called
    And 60 milliseconds pass
    Then the property "zooming" of "d" is false
    And the property "scale" of "d" is 1
    And the property "opacity" of "d" is not 1
    When 400 milliseconds pass
    Then the property "opacity" of "d" is 1

  Scenario: It fits a narrow window
    When "Main.ljos" is loaded
    And the method "open" of "d" is called
    And 400 milliseconds pass
    Then the property "width" of "d" is 368

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "surface" of "d" is "#1d232a"

  Rule: A using file changes how a dialog looks without an edit to it

    Scenario: A dialog takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 600; height: 500
            Dialog {
                id: own
                objectName: "own"
                title: "Rename"; description: "Pick a new name."
                ground: "#0e7c66"; ink: "#ffffff"; faint: "#dddddd"; line: "#123456"
                radius: 0; padding: 12; font.pixelSize: 22
                Component.onCompleted: own.open()
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "own" is "#0e7c66"
      And the property "surface" of "own" is "#0e7c66"
      And the property "background.border.color" of "own" is "#123456"
      And the property "background.radius" of "own" is 0
      And the property "leftPadding" of "own" is 12
      And the property "topPadding" of "own" is 12
      And the property "contentItem.children.0.color" of "own" is "#ffffff"
      And the property "contentItem.children.0.font.pixelSize" of "own" is 22
      And the property "contentItem.children.1.color" of "own" is "#dddddd"
