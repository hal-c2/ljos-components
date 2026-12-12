# Sources: docs/DESIGN.md (Diff); daisyUI's diff (https://daisyui.com/components/diff/)
@ljos-only
Feature: Diff
  Two versions of one thing lie over each other, split by a line. Dragging
  the line, or the arrow keys, shows more of one or the other; a screen
  reader reads a slider at how much of the first shows. With the layout
  mirrored the first is on the right. Nothing eases, so reduced motion has
  nothing to take out. A named theme colours the line and its grip.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a slider at how much of the first shows
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Diff {
              width: 400; height: 240
              label: "Photo"
              before: Rectangle { anchors.fill: parent; fill: "#336699" }
              after: Rectangle { anchors.fill: parent; fill: "#cc9933" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the "slider" named "Photo" is at 50 in the range 0 to 100

  Scenario: Dragging the line, or the arrow keys, moves it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Diff {
              objectName: "d"
              width: 400; height: 240
              label: "Photo"
              before: Rectangle { anchors.fill: parent; fill: "#336699" }
              after: Rectangle { anchors.fill: parent; fill: "#cc9933" }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user drags from 200, 120 to 300, 120
    Then the property "value" of "d" is 75
    And the property "split" of "d" is at least 299
    And the property "split" of "d" is at most 301
    And the pixel at 250, 120 of the window is "#336699"
    And the pixel at 350, 120 of the window is "#cc9933"
    When the user presses "Left"
    Then the property "value" of "d" is 74
    And the "slider" named "Photo" is at 74 in the range 0 to 100

  Scenario: With the layout mirrored the first is on the right
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          LayoutMirroring.enabled: true
          LayoutMirroring.childrenInherit: true
          Diff {
              objectName: "d"
              width: 400; height: 240
              before: Rectangle { anchors.fill: parent; fill: "#336699" }
              after: Rectangle { anchors.fill: parent; fill: "#cc9933" }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user drags from 200, 120 to 300, 120
    Then the property "value" of "d" is 25
    And the pixel at 350, 120 of the window is "#336699"
    And the pixel at 250, 120 of the window is "#cc9933"

  Scenario: A named theme colours the line and its grip
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Diff { objectName: "d"; width: 400; height: 240 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "grip" of "d" is "#1d232a"

  Rule: A using file changes how a diff looks without an edit to it

    Scenario: A diff takes its own grip and line colours
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 400
            Diff { objectName: "d"; grip: "#ff0000"; gripInk: "#00ff00"; edge: "#0000ff" }
        }
        """
      When "Main.ljos" is loaded
      Then the property "handle.children.0.fill" of "d" is "#ff0000"
      And the property "handle.children.1.fill" of "d" is "#ff0000"
      And the property "handle.children.1.border.color" of "d" is "#0000ff"
      And the property "handle.children.1.children.0.color" of "d" is "#00ff00"
