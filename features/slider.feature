# Sources: docs/DESIGN.md (Slider); daisyUI's range (https://daisyui.com/components/range/),
# shadcn/ui's slider (https://ui.shadcn.com/docs/components/slider)
@ljos-only
Feature: Slider
  A slider is a track filled up to a round thumb. A click, the arrow keys
  and a screen reader move it, and a screen reader reads it as a slider
  with its value and range. While it is held or has the keyboard a halo
  grows around the thumb; with reduced motion the halo only fades in, at
  its full size. A named theme colours it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a slider with its value and range
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Slider { label: "Volume"; hint: "Of the speakers"; from: 0; to: 10; value: 4; stepSize: 1 }
      }
      """
    When "Main.ljos" is loaded
    Then the "slider" named "Volume" is at 4 in the range 0 to 10
    And the "slider" named "Volume" is described as "Of the speakers"

  Scenario: The arrow keys step it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Slider { objectName: "s"; label: "Volume"; from: 0; to: 10; value: 4; stepSize: 1; focus: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Right"
    And the user presses "Right"
    Then the property "value" of "s" is 6
    When the user presses "Left"
    Then the "slider" named "Volume" is at 5 in the range 0 to 10

  Scenario: A click moves the thumb there
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Slider { objectName: "s"; width: 200; label: "Volume"; from: 0; to: 10; value: 0; stepSize: 1 }
      }
      """
    When "Main.ljos" is loaded
    And the user presses the pointer at 100, 20
    And the user releases the pointer at 100, 20
    Then the property "value" of "s" is 5

  Scenario: A screen reader moves it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Slider { objectName: "s"; label: "Volume"; from: 0; to: 10; value: 4; stepSize: 1 }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "slider" named "Volume" to increase
    Then the property "value" of "s" is 5

  Scenario: The halo grows in around the thumb
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Slider { objectName: "s"; label: "Volume"; value: 0.5 }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And 40 milliseconds pass
    Then the property "haloScale" of "s" is at least 0.55
    And the property "haloScale" of "s" is at most 0.95
    When 400 milliseconds pass
    Then the property "haloScale" of "s" is 1
    And the property "haloOpacity" of "s" is 1

  Scenario: With reduced motion the halo only fades in, at its full size
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Slider { objectName: "s"; label: "Volume"; value: 0.5 }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And 40 milliseconds pass
    Then the property "haloScale" of "s" is 1
    And the property "haloOpacity" of "s" is at least 0.05
    And the property "haloOpacity" of "s" is at most 0.95
    When 400 milliseconds pass
    Then the property "haloOpacity" of "s" is 1

  Scenario: A named theme colours the track
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Slider { objectName: "s"; label: "Volume"; color: "primary"; value: 0.5 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "s" is "#605dff"
    And the property "fill" of "filled" is "#605dff"

  Rule: A using file changes how a slider looks without an edit to it

    Scenario: A slider takes its own colours, corners and sizes
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Slider {
                objectName: "s"; label: "Volume"; value: 0.5
                ink: "#ff0000"; track: "#00ff00"; thumb: "#0000ff"
                radius: 1; thickness: 10; knob: 30
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "s" is "#00ff00"
      And the property "background.radius" of "s" is 1
      And the property "background.height" of "s" is 10
      And the property "fill" of "filled" is "#ff0000"
      And the property "handle.width" of "s" is 30
      And the property "handle.children.1.fill" of "s" is "#0000ff"
      And the property "handle.children.1.border.color" of "s" is "#ff0000"
