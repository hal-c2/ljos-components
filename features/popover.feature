# Sources: docs/DESIGN.md (Popover); daisyUI's dropdown (https://daisyui.com/components/dropdown/),
# shadcn/ui's popover (https://ui.shadcn.com/docs/components/popover)
@ljos-only
Feature: Popover
  A popover opens beside the control it belongs to, below it unless told
  otherwise and on the other side where there is no room, with the
  keyboard inside it. Escape, a press outside or its control again close
  it, and the keyboard goes back to the control.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string pick: ""
          property bool up: false
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Button {
              id: dims
              objectName: "dims"
              x: 20; y: 20
              text: "Dimensions"
              focus: true
              onClicked: p.opened ? p.close() : p.open()
              Popover {
                  id: p
                  objectName: "p"
                  edge: root.up ? Edge.Top : Edge.Bottom
                  title: "Dimensions"
                  description: "Set the size of the layer."
                  Input { width: parent.width; label: "Width"; text: "100%" }
              }
          }
      }
      """

  Scenario: Opened, it sits below its control with the keyboard inside it
    When "Main.qml" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    Then the property "visible" of "p" is true
    And the property "y" of "p" is at least 40
    And the property "activeFocus" of "dims" is false
    # A reader meets a dialog; its name, the title, waits on ljos-ui
    # carrying a popup's Accessible.name to its node.
    And the "textinput" named "Width" is inside the "dialog" named ""

  Scenario: Escape closes it and the keyboard goes back to its control
    When "Main.qml" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    And the user presses "Escape"
    And 100 milliseconds pass
    Then the property "visible" of "p" is false
    And the accessibility tree's focus is the "button" named "Dimensions"

  Scenario: A press outside closes it
    When "Main.qml" is loaded
    And the method "open" of "p" is called
    And 300 milliseconds pass
    And the user presses the pointer at 380, 380
    And the user releases the pointer at 380, 380
    And 100 milliseconds pass
    Then the property "visible" of "p" is false

  Scenario: Its control closes it again
    When "Main.qml" is loaded
    And the method "open" of "p" is called
    And 300 milliseconds pass
    And the user presses the pointer at 40, 40
    And the user releases the pointer at 40, 40
    And 100 milliseconds pass
    Then the property "visible" of "p" is false

  Scenario: Where there is no room above, it opens below instead
    When "Main.qml" is loaded
    And the property "up" of "root" is set to true
    And the method "open" of "p" is called
    And 300 milliseconds pass
    Then the property "y" of "p" is at least 40

  Scenario: It grows a little as it opens
    When "Main.qml" is loaded
    And the method "open" of "p" is called
    And 50 milliseconds pass
    Then the property "zooming" of "p" is true
    And the property "scale" of "p" is not 1
    When 300 milliseconds pass
    Then the property "scale" of "p" is 1

  Scenario: With reduced motion it fades in at its own size
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    And the method "open" of "p" is called
    And 50 milliseconds pass
    Then the property "zooming" of "p" is false
    And the property "scale" of "p" is 1
    And the property "opacity" of "p" is not 1
    When 300 milliseconds pass
    Then the property "opacity" of "p" is 1

  Scenario: A named theme restyles it
    When "Main.qml" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "surface" of "p" is "#1d232a"

  Rule: A using file changes how a popover looks without an edit to it

    Scenario: A popover takes its own colours, corners, padding and type
      Given the file "Main.qml":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 600; height: 500
            Button {
                x: 20; y: 20; text: "Open"
                Popover {
                    id: own
                    objectName: "own"
                    title: "Dimensions"; description: "Set the size."
                    ground: "#0e7c66"; ink: "#ffffff"; faint: "#dddddd"; line: "#123456"
                    radius: 0; padding: 12; font.pixelSize: 22
                    Component.onCompleted: own.open()
                }
            }
        }
        """
      When "Main.qml" is loaded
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
