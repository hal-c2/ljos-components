# Sources: docs/DESIGN.md (Stat); daisyUI's stat (https://daisyui.com/components/stat/)
@ljos-only
Feature: Stat
  A stat is a figure and what it is: a screen reader reads a group named by
  its title with the value and the line under it inside, and the actions
  under it press as buttons do. Stats side by side share out one box, or
  stack on a phone. A named theme colours the figure.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a group named by the title, the value inside
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Stat { title: "Downloads"; value: "31K"; description: "Jan 1st to Feb 1st" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Downloads"
    And the "label" named "31K" is inside the "group" named "Downloads"
    And the "label" named "Jan 1st to Feb 1st" is inside the "group" named "Downloads"

  Scenario: A stat's title and line are at its size's text size
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Stat { objectName: "m"; title: "Downloads"; value: "31K"; description: "Jan 1st to Feb 1st" }
          Stat { objectName: "s"; y: 200; size: "sm"; title: "Users"; value: "4,200"; description: "Up" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "font.pixelSize" of "m-title" is 14
    And the property "font.pixelSize" of "m-description" is 14
    And the property "font.pixelSize" of "s-title" is 12
    And the property "font.pixelSize" of "s-description" is 12

  Scenario: A stat's action presses
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          id: root
          objectName: "root"
          property int added: 0
          Stat {
              title: "Balance"; value: "$89,400"
              Button { text: "Add funds"; size: "sm"; onClicked: root.added++ }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Add funds"
    Then the property "added" of "root" is 1
    And the "button" named "Add funds" is inside the "group" named "Balance"

  Scenario: Stats side by side share the box, and stacked fill it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 800; height: 600
          Stats {
              objectName: "row"
              width: 600
              label: "This month"
              Stat { objectName: "a"; title: "Downloads"; value: "31K" }
              Stat { objectName: "b"; title: "Users"; value: "4,200" }
          }
          Stats {
              objectName: "column"
              y: 200
              width: 300
              vertical: true
              Stat { objectName: "c"; title: "Downloads"; value: "31K" }
              Stat { objectName: "d"; title: "Users"; value: "4,200" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "a" is 300
    And the property "x" of "b" is 300
    And the property "y" of "b" is 0
    And the property "width" of "c" is 300
    And the property "width" of "d" is 300
    And the property "x" of "d" is 0
    And the property "y" of "d" is at least 80
    And the "group" named "Users" is inside the "group" named "This month"

  Scenario: A named theme colours the figure
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Stat { objectName: "s"; title: "Users"; value: "4,200"; color: "success" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "valueInk" of "s" is "#00d390"

  Rule: A using file changes how a stat looks without an edit to it

    Scenario: Stats and a stat take their own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 700; height: 300
            Stats {
                objectName: "ss"; width: 600
                ground: "#fff8e6"; line: "#aa5500"; radius: 4
                Stat {
                    objectName: "s"; title: "Users"; value: "4,200"; description: "Up"
                    ink: "#0e7c66"; muted: "#776655"; padding: 10; font.pixelSize: 50
                }
                Stat { objectName: "t"; title: "Views"; value: "9" }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "ss" is "#fff8e6"
      And the property "border.color" of "ss" is "#aa5500"
      And the property "radius" of "ss" is 4
      And the property "fill" of "ss-line-0" is "#aa5500"
      And the property "color" of "s-value" is "#0e7c66"
      And the property "font.pixelSize" of "s-value" is 50
      And the property "color" of "s-title" is "#776655"
      And the property "color" of "s-description" is "#776655"
      And the property "children.0.x" of "s" is 10
      And the property "children.0.y" of "s" is 10
