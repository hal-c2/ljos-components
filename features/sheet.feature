# Sources: docs/DESIGN.md (Sheet); daisyUI's drawer (https://daisyui.com/components/drawer/),
# shadcn/ui's sheet and drawer (https://ui.shadcn.com/docs/components/sheet,
# https://ui.shadcn.com/docs/components/drawer)
@ljos-only
Feature: Sheet
  A sheet slides in from an edge of the window over a shade, is read as a
  dialog named by its title, closes on Escape, its close button or a press
  on the shade, and gives the keyboard back. With reduced motion it does
  not slide: it fades in where it ends up.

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
          property string edge: "right"
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Button { objectName: "open"; text: "Filters"; focus: true; onClicked: s.open() }
          Sheet {
              id: s
              objectName: "s"
              side: root.edge
              title: "Filters"
              description: "Narrow what the list shows."
              onAccepted: root.log += "accepted;"
              onRejected: root.log += "rejected;"
              Text { text: "Only unread" }
              actions: [Button { text: "Apply"; color: "primary"; onClicked: s.accept() }]
          }
      }
      """

  Scenario: Opened, it is a dialog named by its title at the right edge, with the keyboard inside it
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 500 milliseconds pass
    Then the property "visible" of "s" is true
    And the property "width" of "s" is 352
    And the property "height" of "s" is 400
    And the property "x" of "s" is 48
    And the accessibility tree has a "dialog" named "Filters"
    And the "button" named "Apply" is inside the "dialog" named "Filters"
    And the property "activeFocus" of "open" is false

  Scenario: It slides in from its edge
    When "Main.ljos" is loaded
    And the method "open" of "s" is called
    And 60 milliseconds pass
    Then the property "sliding" of "s" is true
    And the property "x" of "s" is at least 60
    And the property "opacity" of "s" is 1
    When 500 milliseconds pass
    Then the property "x" of "s" is 48

  Scenario: A left sheet slides in from the left
    When "Main.ljos" is loaded
    And the property "edge" of "root" is set to "left"
    And the method "open" of "s" is called
    And 60 milliseconds pass
    Then the property "x" of "s" is not 0
    When 500 milliseconds pass
    Then the property "x" of "s" is 0
    And the property "height" of "s" is 400

  Scenario: A bottom sheet spans the window and sits on its foot
    When "Main.ljos" is loaded
    And the property "edge" of "root" is set to "bottom"
    And the method "open" of "s" is called
    And 500 milliseconds pass
    Then the property "width" of "s" is 400
    And the property "y" of "s" is at least 100

  Scenario: With reduced motion it fades in where it ends up, and does not slide
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the method "open" of "s" is called
    And 60 milliseconds pass
    Then the property "sliding" of "s" is false
    And the property "fading" of "s" is true
    And the property "x" of "s" is 48
    And the property "opacity" of "s" is not 1
    When 500 milliseconds pass
    Then the property "opacity" of "s" is 1

  Scenario: Escape closes it and the keyboard goes back to what opened it
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 500 milliseconds pass
    And the user presses "Escape"
    And 500 milliseconds pass
    Then the property "visible" of "s" is false
    And the property "log" of "root" is "rejected;"
    And the accessibility tree's focus is the "button" named "Filters"

  Scenario: Its close button closes it
    When "Main.ljos" is loaded
    And the method "open" of "s" is called
    And 500 milliseconds pass
    And the user clicks the "button" "Close"
    And 500 milliseconds pass
    Then the property "visible" of "s" is false
    And the property "log" of "root" is "rejected;"

  Scenario: A press on the shade closes it
    When "Main.ljos" is loaded
    And the method "open" of "s" is called
    And 500 milliseconds pass
    And the user presses the pointer at 10, 200
    And the user releases the pointer at 10, 200
    And 500 milliseconds pass
    Then the property "visible" of "s" is false

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "surface" of "s" is "#1d232a"

  Rule: A using file changes how a sheet looks without an edit to it

    Scenario: A sheet takes its own colours, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 600; height: 500
            Sheet {
                id: own
                objectName: "own"
                title: "Filters"; description: "Narrow the list."
                ground: "#0e7c66"; ink: "#ffffff"; faint: "#dddddd"; line: "#123456"
                padding: 12; font.pixelSize: 22
                Component.onCompleted: own.open()
            }
        }
        """
      When "Main.ljos" is loaded
      And 600 milliseconds pass
      Then the property "background.fill" of "own" is "#0e7c66"
      And the property "surface" of "own" is "#0e7c66"
      And the property "background.children.0.fill" of "own" is "#123456"
      And the property "leftPadding" of "own" is 12
      And the property "topPadding" of "own" is 12
      And the property "contentItem.children.0.children.0.children.0.color" of "own" is "#ffffff"
      And the property "contentItem.children.0.children.0.children.0.font.pixelSize" of "own" is 22
      And the property "contentItem.children.0.children.0.children.1.color" of "own" is "#dddddd"
