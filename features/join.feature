# Sources: docs/DESIGN.md (Button group); daisyUI's join
# (https://daisyui.com/components/join/), shadcn/ui's button group
# (https://ui.shadcn.com/docs/components/button-group)
@ljos-only
Feature: Join
  A join presses buttons and toggles together into one: only its outer
  corners are round, and a screen reader reads a group with its name. Each
  button in it still clicks on its own. It moves nothing, so reduced motion
  leaves it as it is; a named theme colours what is in it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a named group of buttons
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Join { label: "Pages"; Button { text: "1" } Button { text: "2" } Button { text: "3" } }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Pages"
    And the accessibility tree has a "button" named "2"

  Scenario: Only the outer corners are round
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Join {
              Button { objectName: "a"; text: "1" }
              Button { objectName: "b"; text: "2" }
              Button { objectName: "c"; text: "3" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "joint" of "a" is "first"
    And the property "joint" of "b" is "middle"
    And the property "joint" of "c" is "last"

  Scenario: A join that stands up says so to each button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Join { vertical: true; Button { objectName: "a"; text: "Up" } Button { objectName: "b"; text: "Down" } }
      }
      """
    When "Main.ljos" is loaded
    Then the property "jointVertical" of "a" is true
    And the property "joint" of "b" is "last"
    And the property "y" of "b" is at least 30

  Scenario: A hidden button leaves the row and the next one takes its corners
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Join { Button { objectName: "a"; text: "1" } Button { objectName: "b"; text: "2" } Button { text: "3"; visible: false } }
      }
      """
    When "Main.ljos" is loaded
    Then the property "joint" of "b" is "last"

  Scenario: Each button still clicks on its own
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          property int picked: 0
          objectName: "root"
          Join {
              Button { text: "1"; onClicked: root.picked = 1 }
              Button { text: "2"; onClicked: root.picked = 2 }
          }
          id: root
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "2"
    Then the property "picked" of "root" is 2

  Scenario: With reduced motion a join keeps its shape
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Join { Button { objectName: "a"; text: "1" } Toggle { objectName: "b"; text: "2" } }
      }
      """
    When "Main.ljos" is loaded
    Then the property "joint" of "a" is "first"
    And the property "joint" of "b" is "last"

  Scenario: A named theme colours a joined button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Join { Button { objectName: "a"; text: "1"; color: "primary" } Button { text: "2" } }
      }
      """
    When "Main.ljos" is loaded
    Then the property "shown" of "a" is "#605dff"
