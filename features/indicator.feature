# Sources: docs/DESIGN.md (Indicator / Status); daisyUI's indicator
# (https://daisyui.com/components/indicator/) and status (https://daisyui.com/components/status/)
@ljos-only
Feature: Indicator and Status
  A status is a small dot that says how something is: a screen reader reads
  a picture named by its label. A pulsing one sends a ring out from it; with
  reduced motion the ring does not grow and the dot breathes in place. An
  indicator puts a mark's centre on an edge of what it marks, at the top end
  unless placed elsewhere, and start and end follow the reading direction.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A status with a label reads as a picture named by it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 200; height: 100
          Status { color: "success"; label: "Online" }
          Status { x: 40; color: "error" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "image" named "Online"
    And the accessibility tree has no "image" named ""

  Scenario: A pulsing status sends a ring out from it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 200; height: 100
          Status { objectName: "s"; x: 50; y: 50; color: "error"; pulse: true; label: "Server down" }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "pinging" of "s" is true
    And the property "breathing" of "s" is false
    And the property "ringScale" of "s" is at least 1.2

  Scenario: With reduced motion the ring does not grow and the dot breathes
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 200; height: 100
          Status { objectName: "s"; x: 50; y: 50; color: "error"; pulse: true; label: "Server down" }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "pinging" of "s" is false
    And the property "breathing" of "s" is true
    And the property "ringScale" of "s" is 1
    And the property "dotOpacity" of "s" is at least 0.36
    And the property "dotOpacity" of "s" is at most 0.99

  Scenario: The mark sits on the top end corner, and on the start one when placed there
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Indicator {
              objectName: "end"
              mark: Rectangle { width: 20; height: 20 }
              Rectangle { width: 100; height: 40 }
          }
          Indicator {
              objectName: "start"
              y: 100
              horizontal: "start"; vertical: "bottom"
              mark: Rectangle { width: 20; height: 20 }
              Rectangle { width: 100; height: 40 }
          }
          Indicator {
              objectName: "mirrored"
              y: 200
              LayoutMirroring.enabled: true
              horizontal: "start"
              mark: Rectangle { width: 20; height: 20 }
              Rectangle { width: 100; height: 40 }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "end" is 100
    And the property "markX" of "end" is 90
    And the property "markY" of "end" is -10
    And the property "markX" of "start" is -10
    And the property "markY" of "start" is 30
    And the property "markX" of "mirrored" is 90

  Scenario: What an indicator marks still takes a click, and the mark is read
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 300; height: 200
          property int opened: 0
          Indicator {
              x: 40; y: 40
              mark: Badge { text: "12"; color: "error"; size: "sm" }
              Button { text: "Inbox"; onClicked: root.opened++ }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Inbox"
    Then the property "opened" of "root" is 1
    And the accessibility tree has a "label" named "12"

  Scenario: A named theme colours the dot
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 200; height: 100
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Status { objectName: "s"; color: "error" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "s" is "#ff627d"

  Rule: A using file changes how a status looks without an edit to it

    Scenario: A status takes its own colour and corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 200; height: 100
            Status { objectName: "s"; ground: "#123456"; radius: 2; width: 20; height: 20 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "s-dot" is "#123456"
      And the property "radius" of "s-dot" is 2
      And the property "mark" of "s" is "#123456"
