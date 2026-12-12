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
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the accessibility tree has a "list" named "Team"
    And the "listitem" named "Ada Lovelace" is inside the "list" named "Team"
    And the "listitem" named "Ada Lovelace" is described as "Owner"
    And the "button" named "Remove" is inside the "listitem" named "Grace Hopper"

  Scenario: A row is chosen by a click or the keys, and its action is its own
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    And the window is 500 by 400 pixels
    And the user clicks the "listitem" "Ada"
    Then the property "chosen" of "root" is 1
    When the user presses "Space"
    Then the property "chosen" of "root" is 2
    When the user clicks the "button" "Remove"
    Then the property "removed" of "root" is 1
    And the property "chosen" of "root" is 2

  Scenario: Rows in a list share its width, with a line between
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the property "width" of "a" is 400
    And the property "width" of "b" is 400
    And the property "y" of "b" is at least 40

  Scenario: A named theme colours the row under the pointer
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the property "tint" of "r" is "#191e24"

  Rule: A using file changes how a row or a list looks without an edit to it

    Scenario: A row takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 400
            ListRow {
                objectName: "r"; width: 400; text: "Ada"; description: "Owner"; variant: "outline"
                ground: "#fff8e6"; ink: "#112233"; line: "#aa5500"; muted: "#776655"
                radius: 4; padding: 6; font.weight: Font.Black
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "r" is "#fff8e6"
      And the property "background.border.color" of "r" is "#aa5500"
      And the property "background.radius" of "r" is 4
      And the property "topPadding" of "r" is 6
      And the property "color" of "r-title" is "#112233"
      And the property "font.weight" of "r-title" is 900
      And the property "color" of "r-description" is "#776655"

    Scenario: A row keeps its height and its sides as they were until set
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 400
            ListRow { objectName: "r"; width: 400; text: "Ada"; description: "x" }
        }
        """
      When "Main.ljos" is loaded
      Then the property "height" of "r" is 66
      And the property "leftPadding" of "r" is 12

    Scenario: A list takes its own colours and corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 400
            ItemList {
                objectName: "l"; width: 400
                ground: "#fff8e6"; line: "#aa5500"; radius: 4
                ListRow { text: "Ada" }
                ListRow { text: "Grace" }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "l" is "#fff8e6"
      And the property "border.color" of "l" is "#aa5500"
      And the property "radius" of "l" is 4
      And the property "fill" of "l-line-0" is "#aa5500"
