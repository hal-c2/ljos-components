# Sources: docs/DESIGN.md (Menubar); shadcn/ui's menubar
# (https://ui.shadcn.com/docs/components/menubar)
@ljos-only
Feature: Menubar
  A menu bar is a row of titles, each opening a dropdown menu below it. A
  screen reader meets a menu bar of menu items that open menus; a click or
  a key opens one, the arrows go along the titles, pointing at another
  title while a menu is open opens that one, and reduced motion fades a
  menu in rather than growing it.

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
          Menubar {
              id: bar
              objectName: "bar"
              label: "Editor"
              MenubarMenu {
                  id: file
                  objectName: "file"
                  title: "File"
                  focus: true
                  DropdownItem { text: "New"; onTriggered: root.log += "new;" }
                  DropdownItem { text: "Save"; onTriggered: root.log += "save;" }
              }
              MenubarMenu {
                  objectName: "edit"
                  title: "Edit"
                  DropdownItem { text: "Undo"; onTriggered: root.log += "undo;" }
              }
              MenubarMenu {
                  objectName: "view"
                  title: "View"
                  DropdownItem { text: "Zoom in" }
              }
          }
      }
      """

  Scenario: It is a menu bar of titles that open menus
    When "Main.ljos" is loaded
    Then the accessibility tree has a "menubar" named "Editor"
    And the "menuitem" named "File" is inside the "menubar" named "Editor"
    And the "menuitem" named "View" is inside the "menubar" named "Editor"
    And the "menuitem" named "File" is expandable
    And the "menuitem" named "File" is not expanded

  Scenario: A click opens a title's menu below it, and a row runs
    When "Main.ljos" is loaded
    And the user clicks the "menuitem" "Edit"
    And 300 milliseconds pass
    Then the accessibility tree has a "menu" named "Edit"
    And the "menuitem" named "Undo" is inside the "menu" named "Edit"
    And the "menuitem" named "Edit" is expanded
    And the property "openIndex" of "bar" is 1
    When the user clicks the "menuitem" "Undo"
    And 100 milliseconds pass
    Then the property "log" of "root" is "undo;"
    And the property "openIndex" of "bar" is -1

  Scenario: Pointing at another title while a menu is open opens that one
    When "Main.ljos" is loaded
    And the user clicks the "menuitem" "File"
    And 300 milliseconds pass
    And the user moves the pointer to 150, 20
    And 300 milliseconds pass
    Then the property "x" of "view" is at most 140
    And the property "openIndex" of "bar" is 2
    And the property "isOpen" of "view" is true
    And the property "isOpen" of "file" is false

  Scenario: The arrows go along the titles, Down opens one and Escape gives the keyboard back
    When "Main.ljos" is loaded
    And the user presses "Right"
    Then the accessibility tree's focus is the "menuitem" named "Edit"
    When the user presses "Right"
    And the user presses "Right"
    Then the accessibility tree's focus is the "menuitem" named "File"
    When the user presses "Left"
    Then the accessibility tree's focus is the "menuitem" named "View"
    When the user presses "Down"
    And 300 milliseconds pass
    Then the accessibility tree has a "menu" named "View"
    When the user presses "Escape"
    And 100 milliseconds pass
    Then the property "openIndex" of "bar" is -1
    And the accessibility tree's focus is the "menuitem" named "View"

  Scenario: With reduced motion a menu fades in at its own size
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user presses "Space"
    And 50 milliseconds pass
    Then the property "zooming" of "file-menu" is false
    And the property "opacity" of "file-menu" is at most 0.99
    And the property "scale" of "file-menu" is 1
    When 300 milliseconds pass
    Then the property "opacity" of "file-menu" is 1

  Scenario: A named theme restyles the bar
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "fill" of "bar" is "#1d232a"

  Rule: A using file changes how a menu bar looks without an edit to it

    Scenario: A menu bar and its titles take their own colours and measures
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            Menubar {
                objectName: "b"
                ground: "#f3efe6"; line: "#ff0000"; radius: 0; padding: 10; spacing: 8
                MenubarMenu {
                    objectName: "file"; title: "File"
                    ground: "#fff4d6"; ink: "#7a4b00"; radius: 999; padding: 20; font.italic: true
                    DropdownItem { text: "New" }
                }
                MenubarMenu { title: "Edit"; DropdownItem { text: "Undo" } }
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "fill" of "b" is "#f3efe6"
      And the property "border.color" of "b" is "#ff0000"
      And the property "radius" of "b" is 0
      And the property "children.0.x" of "b" is 10
      And the property "children.0.spacing" of "b" is 8
      And the property "background.fill" of "file" is "#fff4d6"
      And the property "background.radius" of "file" is 999
      And the property "leftPadding" of "file" is 20
      And the property "contentItem.children.0.color" of "file" is "#7a4b00"
      And the property "contentItem.children.0.font.italic" of "file" is true
