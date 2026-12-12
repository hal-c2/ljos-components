# Sources: docs/DESIGN.md (Dropdown menu); daisyUI's dropdown and menu
# (https://daisyui.com/components/dropdown/, https://daisyui.com/components/menu/),
# shadcn/ui's dropdown menu (https://ui.shadcn.com/docs/components/dropdown-menu)
@ljos-only
Feature: Dropdown menu
  A dropdown menu opens from a button, is read as a menu of menu items,
  moves along its rows with the arrow keys, runs one on Return or a click,
  toggles a checkable row, and closes on Escape with the keyboard back on
  the button.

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
          Button { id: more; objectName: "more"; text: "Options"; focus: true; onClicked: m.popup(more, 0, more.height + 4) }
          DropdownMenu {
              id: m
              objectName: "m"
              title: "Options"
              DropdownItem { text: "New file"; iconName: "file"; shortcut: "Ctrl+N"; onTriggered: root.log += "new;" }
              DropdownItem { objectName: "hidden"; text: "Show hidden"; checkable: true; onTriggered: root.log += "hidden;" }
              DropdownSeparator {}
              DropdownItem { objectName: "del"; text: "Delete"; iconName: "trash"; destructive: true; onTriggered: root.log += "delete;" }
          }
      }
      """

  Scenario: Opened, it is a menu of menu items under its button
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    Then the property "visible" of "m" is true
    And the property "y" of "m" is at least 40
    And the accessibility tree has a "menu" named "Options"
    And the "menuitem" named "New file" is inside the "menu" named "Options"
    And the "menuitem" named "Delete" is inside the "menu" named "Options"

  Scenario: The arrow keys move along the rows and Return runs one
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    And the user presses "Down"
    And the user presses "Return"
    And 100 milliseconds pass
    Then the property "log" of "root" is "new;"
    And the property "visible" of "m" is false

  Scenario: A click on a checkable row checks it
    When "Main.ljos" is loaded
    And the method "open" of "m" is called
    And 300 milliseconds pass
    And the user clicks the "menuitem" "Show hidden"
    And 100 milliseconds pass
    Then the property "checked" of "hidden" is true
    And the property "log" of "root" is "hidden;"
    When the method "open" of "m" is called
    And 300 milliseconds pass
    Then the "menuitem" named "Show hidden" is checked
    And the "menuitem" named "New file" is not checkable

  Scenario: Escape closes it and the keyboard goes back to the button
    When "Main.ljos" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    And the user presses "Escape"
    And 100 milliseconds pass
    Then the property "visible" of "m" is false
    And the accessibility tree's focus is the "button" named "Options"

  Scenario: It grows a little as it opens
    When "Main.ljos" is loaded
    And the method "open" of "m" is called
    And 40 milliseconds pass
    Then the property "zooming" of "m" is true
    And the property "scale" of "m" is not 1
    When 300 milliseconds pass
    Then the property "scale" of "m" is 1
    And the property "opacity" of "m" is 1

  Scenario: With reduced motion it fades in at its own size
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the method "open" of "m" is called
    And 40 milliseconds pass
    Then the property "zooming" of "m" is false
    And the property "scale" of "m" is 1
    And the property "opacity" of "m" is not 1
    When 300 milliseconds pass
    Then the property "opacity" of "m" is 1

  Scenario: A named theme restyles it, and a destructive row is in its error colour
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "surface" of "m" is "#1d232a"
    And the property "ink" of "del" is "#ff627d"

  Rule: A using file changes how a dropdown menu looks without an edit to it

    Scenario: A menu, its rows and its separators take their own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 500; height: 400
            DropdownMenu {
                id: own
                objectName: "own"
                title: "Options"
                ground: "#0e7c66"; line: "#123456"; radius: 0
                DropdownItem {
                    objectName: "row"; text: "Copy"; iconName: "copy"; shortcut: "Ctrl+C"
                    ink: "#ffffff"; faint: "#dddddd"; keysInk: "#cccccc"; ground: "#111111"; litGround: "#222222"
                    radius: 0; padding: 12; font.pixelSize: 18
                }
                DropdownSeparator { objectName: "sep"; line: "#abcdef" }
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
      And the property "background.fill" of "row" is "#111111"
      And the property "background.radius" of "row" is 0
      And the property "leftPadding" of "row" is 12
      And the property "contentItem.children.0.color" of "row" is "#dddddd"
      And the property "contentItem.children.1.color" of "row" is "#ffffff"
      And the property "contentItem.children.1.font.pixelSize" of "row" is 18
      And the property "contentItem.children.2.color" of "row" is "#cccccc"
      And the property "contentItem.fill" of "sep" is "#abcdef"
