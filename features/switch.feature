# Sources: docs/DESIGN.md (Switch); daisyUI's toggle (https://daisyui.com/components/toggle/),
# shadcn/ui's switch (https://ui.shadcn.com/docs/components/switch)
@ljos-only
Feature: Switch
  A switch is flipped by a click, by Space and by a screen reader's
  request, says whether it is on, and a named theme restyles it. Its knob
  slides; with reduced motion it does not move, the knob at the old end
  fades out as the one at the new end fades in.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A click turns it on, and a screen reader reads it checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Switch { objectName: "wifi"; text: "Wi-Fi"; color: "success" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "switch" "Wi-Fi"
    Then the property "checked" of "wifi" is true
    And the "switch" named "Wi-Fi" is checked

  Scenario: Space flips the focused switch
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Switch { objectName: "wifi"; text: "Wi-Fi"; focus: true; checked: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    Then the property "checked" of "wifi" is false

  Scenario: A screen reader flips it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Switch { objectName: "wifi"; text: "Wi-Fi"; hint: "Joins known networks" }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "switch" named "Wi-Fi" to press
    Then the property "checked" of "wifi" is true
    And the "switch" named "Wi-Fi" is described as "Joins known networks"

  Scenario: The knob slides to the other end
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Switch { objectName: "wifi"; text: "Wi-Fi" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "switch" "Wi-Fi"
    And 50 milliseconds pass
    Then the property "sliding" of "wifi" is true
    And the property "knobX" of "wifi" is at least 5
    And the property "knobX" of "wifi" is at most 18
    When 300 milliseconds pass
    Then the property "knobX" of "wifi" is 19

  Scenario: With reduced motion the knob does not move; the two ends cross-fade
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Switch { objectName: "wifi"; text: "Wi-Fi" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "switch" "Wi-Fi"
    And 50 milliseconds pass
    Then the property "fading" of "wifi" is true
    And the property "onKnob" of "wifi" is at least 0.05
    And the property "onKnob" of "wifi" is at most 0.95
    When 300 milliseconds pass
    Then the property "onKnob" of "wifi" is 1

  Scenario: A hint is drawn under the text, and the switch grows to hold it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          Switch { objectName: "plain"; text: "Bluetooth" }
          Switch { objectName: "hinted"; text: "Wi-Fi"; hint: "Joins known networks"; y: 60 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "contentItem.children.0.visible" of "plain" is false
    And the property "contentItem.children.0.visible" of "hinted" is true
    And the property "contentItem.children.0.text" of "hinted" is "Joins known networks"
    And the property "contentItem.children.0.y" of "hinted" is at least 30
    And the property "height" of "plain" is 40
    And the property "height" of "hinted" is at least 52
    And the property "indicator.y" of "plain" is 8.5
    And the property "indicator.y" of "hinted" is 8.5
    And the "switch" named "Wi-Fi" is described as "Joins known networks"

  Scenario: A hint with no text beside it still has room
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Row {
          Switch { objectName: "bare"; hint: "Optional" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "contentItem.children.0.visible" of "bare" is true
    And the property "contentItem.children.0.width" of "bare" is at least 40
    And the property "contentItem.children.0.lineCount" of "bare" is 1

  Scenario: A named theme restyles the switch
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Switch { objectName: "wifi"; text: "Wi-Fi"; color: "primary"; checked: true }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "indicator.fill" of "wifi" is "#605dff"

  Rule: A using file changes how a switch looks without an edit to it

    Scenario: A switch takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Column {
            width: 300; height: 200
            Switch {
                objectName: "off"; text: "Off"
                ground: "#fff8e7"; line: "#123456"; ink: "#0e7c66"; thumb: "#999999"; radius: 2
                font.pixelSize: 18
            }
            Switch {
                objectName: "on"; text: "On"; checked: true
                mark: "#0e7c66"; markInk: "#ffcc00"; markLine: "#654321"
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "indicator.fill" of "off" is "#fff8e7"
      And the property "indicator.border.color" of "off" is "#123456"
      And the property "indicator.radius" of "off" is 2
      And the property "indicator.children.0.fill" of "off" is "#999999"
      And the property "contentItem.color" of "off" is "#0e7c66"
      And the property "contentItem.font.pixelSize" of "off" is 18
      And the property "indicator.fill" of "on" is "#0e7c66"
      And the property "indicator.border.color" of "on" is "#654321"
      And the property "indicator.children.0.fill" of "on" is "#ffcc00"
