# Sources: docs/DESIGN.md (Item / List); shadcn's Item (https://ui.shadcn.com/docs/components/item)
@ljos-only
Feature: Item and list
  A row of a list shows something first, a title over a line that says
  more, and actions at the end: a screen reader reads a list item named by
  the title and described by the line, inside a list named by its label.
  A row is chosen by a click or by the keys, and its own actions press as
  buttons do. Rows do not move, so reduced motion leaves them as they are.
  A named theme colours the row under the pointer.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a list of rows, each with its line
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          ItemList {
              width: 500; label: "Team"
              ListRow { text: "Ada Lovelace"; description: "Owner" }
              ListRow { text: "Grace Hopper"; description: "Member"
                        actions: Button { text: "Remove"; size: "sm" } }
          }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "list" named "Team"
    And the "listitem" named "Ada Lovelace" is inside the "list" named "Team"
    And the "listitem" named "Ada Lovelace" is described as "Owner"
    And the "button" named "Remove" is inside the "listitem" named "Grace Hopper"

  Scenario: A row is chosen by a click or the keys, and its action is its own
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 500; height: 400
          property int chosen: 0
          property int removed: 0
          ItemList {
              width: 500
              ListRow { objectName: "a"; text: "Ada"; focus: true; onClicked: root.chosen++ }
              ListRow { text: "Grace"; onClicked: root.chosen += 10
                        actions: Button { text: "Remove"; size: "sm"; onClicked: root.removed++ } }
          }
      }
      """
    When "Main.qml" is loaded
    And the window is 500 by 400 pixels
    And the user clicks the "listitem" "Ada"
    Then the property "chosen" of "root" is 1
    When the user presses "Space"
    Then the property "chosen" of "root" is 2
    When the user clicks the "button" "Remove"
    Then the property "removed" of "root" is 1
    And the property "chosen" of "root" is 2

  Scenario: Rows in a list share its width, with a line between
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          ItemList {
              width: 408
              ListRow { objectName: "a"; text: "Ada" }
              ListRow { objectName: "b"; text: "Grace" }
          }
      }
      """
    When "Main.qml" is loaded
    Then the property "width" of "a" is 400
    And the property "width" of "b" is 400
    And the property "y" of "b" is at least 40

  Scenario: A named theme colours the row under the pointer
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          ListRow { objectName: "r"; width: 400; text: "Ada"; highlighted: true }
      }
      """
    When "Main.qml" is loaded
    Then the property "tint" of "r" is "#191e24"
