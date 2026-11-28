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
    When "Main.qml" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    Then the property "visible" of "m" is true
    And the property "y" of "m" is at least 40
    And the accessibility tree has a "menu" named "Options"
    And the "menuitem" named "New file" is inside the "menu" named "Options"
    And the "menuitem" named "Delete" is inside the "menu" named "Options"

  Scenario: The arrow keys move along the rows and Return runs one
    When "Main.qml" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    And the user presses "Down"
    And the user presses "Return"
    And 100 milliseconds pass
    Then the property "log" of "root" is "new;"
    And the property "visible" of "m" is false

  Scenario: A click on a checkable row checks it
    When "Main.qml" is loaded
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
    When "Main.qml" is loaded
    And the user presses "Space"
    And 300 milliseconds pass
    And the user presses "Escape"
    And 100 milliseconds pass
    Then the property "visible" of "m" is false
    And the accessibility tree's focus is the "button" named "Options"

  Scenario: It grows a little as it opens
    When "Main.qml" is loaded
    And the method "open" of "m" is called
    And 40 milliseconds pass
    Then the property "zooming" of "m" is true
    And the property "scale" of "m" is not 1
    When 300 milliseconds pass
    Then the property "scale" of "m" is 1
    And the property "opacity" of "m" is 1

  Scenario: With reduced motion it fades in at its own size
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    And the method "open" of "m" is called
    And 40 milliseconds pass
    Then the property "zooming" of "m" is false
    And the property "scale" of "m" is 1
    And the property "opacity" of "m" is not 1
    When 300 milliseconds pass
    Then the property "opacity" of "m" is 1

  Scenario: A named theme restyles it, and a destructive row is in its error colour
    When "Main.qml" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "surface" of "m" is "#1d232a"
    And the property "ink" of "del" is "#ff627d"
