# Sources: docs/DESIGN.md (Skeleton); daisyUI's skeleton (https://daisyui.com/components/skeleton/),
# shadcn/ui's skeleton (https://ui.shadcn.com/docs/components/skeleton)
@ljos-only
Feature: Skeleton
  A skeleton stands where something is still loading: a tint of the page
  with a light that sweeps across it. With reduced motion nothing sweeps;
  it is a still tint. A screen reader does not read it, and a named theme
  tints it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A light sweeps across it, again and again
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Skeleton { objectName: "s"; width: 200; height: 20 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "shimmering" of "s" is true
    When 900 milliseconds pass
    Then the property "sweep" of "s" is within 0.25 of 0.5
    When 900 milliseconds pass
    Then the property "sweep" of "s" is at most 0.25

  Scenario: Hidden, it stops sweeping
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Skeleton { objectName: "s"; width: 200; height: 20; visible: false }
      }
      """
    When "Main.ljos" is loaded
    Then the property "shimmering" of "s" is false

  Scenario: With reduced motion it is a still tint
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Rectangle {
          width: 400; height: 200
          fill: "#ffffff"
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          Skeleton { objectName: "s"; width: 200; height: 20 }
      }
      """
    When "Main.ljos" is loaded
    And 900 milliseconds pass
    Then the property "shimmering" of "s" is false
    And the property "still" of "s" is true
    And the property "sweep" of "s" is 0
    And the pixel at 100, 10 of the window is within 2 of "#eeeeee"

  Scenario: A round one is cut to a circle
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Rectangle {
          width: 400; height: 200
          fill: "#000000"
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          Skeleton { width: 40; height: 40; circle: true }
      }
      """
    When "Main.ljos" is loaded
    Then the pixel at 20, 20 of the window is within 2 of "#eeeeee"
    And the pixel at 1, 1 of the window is "#000000"

  Scenario: A screen reader does not read it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Skeleton { objectName: "s"; Accessible.name: "stand-in" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has no "graphic" named "stand-in"
    And the accessibility tree has no "group" named "stand-in"

  Scenario: A named theme tints it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Skeleton { objectName: "s" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "tint" of "s" is "#15191e"

  Rule: A using file changes how a skeleton looks without an edit to it

    Scenario: A skeleton takes its own ground and corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            Skeleton { objectName: "s"; width: 200; ground: "#123456"; radius: 3 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.children.0.fill" of "s" is "#123456"
      And the property "children.1.radius" of "s" is 3
