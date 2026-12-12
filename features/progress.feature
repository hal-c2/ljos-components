# Sources: docs/DESIGN.md (Progress); daisyUI's progress (https://daisyui.com/components/progress/)
# and radial-progress (https://daisyui.com/components/radial-progress/),
# shadcn/ui's progress (https://ui.shadcn.com/docs/components/progress)
@ljos-only
Feature: Progress
  A progress bar is a rounded track filled from the start, and a radial one
  a ring filled clockwise from the top with the value in its middle. A
  screen reader reads a progress indicator with its value and range. A new
  value eases in; with reduced motion nothing grows, the part that changes
  fades. Not knowing how far, a short fill sweeps along the track, or with
  reduced motion stays and pulses. A named theme colours them.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a progress indicator with its value
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Progress { label: "Uploading"; value: 0.4 }
          RadialProgress { y: 40; label: "Storage used"; value: 0.7 }
      }
      """
    When "Main.ljos" is loaded
    Then the "progressindicator" named "Uploading" is at 0.4 in the range 0 to 1
    And the "progressindicator" named "Storage used" is at 0.7 in the range 0 to 1

  Scenario: A new value eases in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Progress { objectName: "p"; width: 200; value: 0.2 }
      }
      """
    When "Main.ljos" is loaded
    And the property "value" of "p" is set to 0.8
    And 50 milliseconds pass
    Then the property "shown" of "p" is at least 0.25
    And the property "shown" of "p" is at most 0.75
    When 300 milliseconds pass
    Then the property "shown" of "p" is 0.8
    And the "progressindicator" named "" is at 0.8 in the range 0 to 1

  Scenario: With reduced motion the part that changes fades, nothing grows
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Progress { objectName: "p"; width: 200; value: 0.2 }
          RadialProgress { objectName: "r"; y: 40; value: 0.2 }
      }
      """
    When "Main.ljos" is loaded
    And the property "value" of "p" is set to 0.8
    And the property "value" of "r" is set to 0.8
    And 60 milliseconds pass
    Then the property "shown" of "p" is 0.8
    And the property "fade" of "p" is at least 0.1
    And the property "fade" of "p" is at most 0.9
    And the property "fade" of "r" is at least 0.1
    And the property "fade" of "r" is at most 0.9
    When 300 milliseconds pass
    Then the property "fade" of "p" is 1
    And the property "settled" of "p" is 0.8
    And the property "settled" of "r" is 0.8
    When the property "value" of "p" is set to 0.3
    And 60 milliseconds pass
    Then the property "shown" of "p" is 0.3
    And the property "fade" of "p" is at least 0.1
    And the property "fade" of "p" is at most 0.9
    When 300 milliseconds pass
    Then the property "settled" of "p" is 0.3

  Scenario: Not knowing how far, a short fill sweeps along the track
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Progress { objectName: "p"; width: 200; indeterminate: true }
      }
      """
    When "Main.ljos" is loaded
    And 600 milliseconds pass
    Then the property "sweeping" of "p" is true
    And the property "sweep" of "p" is within 0.3 of 0.5

  Scenario: With reduced motion it pulses where it is instead
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Progress { objectName: "p"; width: 200; indeterminate: true }
      }
      """
    When "Main.ljos" is loaded
    And 600 milliseconds pass
    Then the property "sweeping" of "p" is false
    And the property "pulsing" of "p" is true
    And the property "sweep" of "p" is 0

  Scenario: The bar and the ring fill from the start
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
          Progress { width: 200; value: 0.5; color: "primary" }
          RadialProgress { y: 40; value: 0.3; color: "primary"; showsValue: false }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the pixel at 50, 4 of the window is within 4 of "#422ad5"
    And the pixel at 150, 4 of the window is not "#422ad5"
    And the pixel at 76, 80 of the window is within 4 of "#422ad5"
    And the pixel at 4, 80 of the window is not "#422ad5"

  Scenario: A named theme colours it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Progress { objectName: "p"; color: "primary" }
          RadialProgress { objectName: "r"; y: 40; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "p" is "#605dff"
    And the property "mark" of "r" is "#605dff"

  Rule: A using file changes how a progress bar looks without an edit to it

    Scenario: A bar and a ring take their own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Progress { objectName: "p"; value: 0.5; ink: "#ff0000"; track: "#00ff00"; radius: 2 }
            RadialProgress {
                objectName: "r"; y: 40; value: 0.5
                ink: "#ff0000"; track: "#00ff00"; valueInk: "#0000ff"; font.pixelSize: 30
            }
        }
        """
      When "Main.ljos" is loaded
      # The ring eases from nothing to its value before its arc shows.
      And 1000 milliseconds pass
      Then the property "background.fill" of "p" is "#00ff00"
      And the property "background.radius" of "p" is 2
      And the property "contentItem.children.0.children.0.fill" of "p" is "#ff0000"
      And the property "contentItem.children.0.children.0.radius" of "p" is 2
      And the property "contentItem.children.1.radius" of "p" is 2
      And the property "contentItem.children.0.data.0.strokeColor" of "r" is "#00ff00"
      And the property "contentItem.children.0.data.1.strokeColor" of "r" is "#ff0000"
      And the property "contentItem.children.2.color" of "r" is "#0000ff"
      And the property "contentItem.children.2.font.pixelSize" of "r" is 30
