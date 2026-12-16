# Sources: docs/DESIGN.md (Checkbox); daisyUI's checkbox (https://daisyui.com/components/checkbox/),
# shadcn/ui's checkbox (https://ui.shadcn.com/docs/components/checkbox)
@ljos-only
Feature: Checkbox
  A check box is ticked by a click, by Space and by a screen reader's
  request, says so to a screen reader, and a named theme restyles it. Its
  tick grows in; with reduced motion it fades in at its full size.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A click ticks it, and a screen reader reads it checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { objectName: "agree"; text: "I agree"; color: "primary"; hint: "Required" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "checkbox" "I agree"
    Then the property "checked" of "agree" is true
    And the "checkbox" named "I agree" is checked
    And the "checkbox" named "I agree" is described as "Required"

  Scenario: Space toggles the focused check box
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { objectName: "agree"; text: "I agree"; focus: true; checked: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    Then the property "checked" of "agree" is false
    And the "checkbox" named "I agree" is not checked

  Scenario: A screen reader ticks it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { objectName: "agree"; text: "I agree" }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "checkbox" named "I agree" to press
    Then the property "checked" of "agree" is true

  Scenario: A partly checked box reads as partly checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { text: "All files"; tristate: true; checkState: CheckState.PartiallyChecked }
      }
      """
    When "Main.ljos" is loaded
    Then the "checkbox" named "All files" is partially checked

  Scenario: The tick grows in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { objectName: "agree"; text: "I agree" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "checkbox" "I agree"
    And 50 milliseconds pass
    Then the property "tickScale" of "agree" is at most 0.95
    And the property "tickScale" of "agree" is at least 0.55
    When 300 milliseconds pass
    Then the property "tickScale" of "agree" is 1

  Scenario: With reduced motion the tick fades in at its full size
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Checkbox { objectName: "agree"; text: "I agree" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "checkbox" "I agree"
    And 40 milliseconds pass
    Then the property "tickScale" of "agree" is 1
    And the property "tickOpacity" of "agree" is at least 0.05
    And the property "tickOpacity" of "agree" is at most 0.95
    When 300 milliseconds pass
    Then the property "tickOpacity" of "agree" is 1

  Scenario: Each size has its own height, and md and up meet a touch target
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          Checkbox { objectName: "xs"; text: "A"; size: "xs" }
          Checkbox { objectName: "md"; text: "A"; y: 40 }
          Checkbox { objectName: "xl"; text: "A"; size: "xl"; y: 100 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "xs" is 24
    And the property "height" of "md" is 40
    And the property "height" of "xl" is 56

  Scenario: A hint is drawn under the text, and the checkbox grows to hold it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          Checkbox { objectName: "plain"; text: "Bluetooth" }
          Checkbox { objectName: "hinted"; text: "Wi-Fi"; hint: "You can leave at any time."; y: 60 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "contentItem.children.0.visible" of "plain" is false
    And the property "contentItem.children.0.visible" of "hinted" is true
    And the property "contentItem.children.0.text" of "hinted" is "You can leave at any time."
    And the property "contentItem.children.0.y" of "hinted" is at least 30
    And the property "height" of "plain" is 40
    And the property "height" of "hinted" is at least 52
    And the property "indicator.y" of "plain" is 10.5
    And the property "indicator.y" of "hinted" is 10.5
    And the "checkbox" named "Wi-Fi" is described as "You can leave at any time."

  Scenario: A hint with no text beside it still has room
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Row {
          Checkbox { objectName: "bare"; hint: "Optional" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "contentItem.children.0.visible" of "bare" is true
    And the property "contentItem.children.0.width" of "bare" is at least 40
    And the property "contentItem.children.0.lineCount" of "bare" is 1

  Scenario: A named theme restyles the check box
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Checkbox { objectName: "agree"; text: "I agree"; color: "primary"; checked: true }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "indicator.fill" of "agree" is "#605dff"

  Rule: A using file changes how a checkbox looks without an edit to it

    Scenario: A checkbox takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Column {
            width: 300; height: 200
            Checkbox {
                objectName: "off"; text: "Off"
                ground: "#fff8e7"; line: "#123456"; ink: "#0e7c66"; radius: 0
                font.pixelSize: 18; font.weight: Font.Bold
            }
            Checkbox {
                objectName: "on"; text: "On"; checked: true
                mark: "#0e7c66"; markInk: "#ffcc00"; markLine: "#654321"
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "indicator.fill" of "off" is "#fff8e7"
      And the property "indicator.border.color" of "off" is "#123456"
      And the property "indicator.radius" of "off" is 0
      And the property "contentItem.color" of "off" is "#0e7c66"
      And the property "contentItem.font.pixelSize" of "off" is 18
      And the property "contentItem.font.weight" of "off" is 700
      And the property "indicator.fill" of "on" is "#0e7c66"
      And the property "indicator.border.color" of "on" is "#654321"
      And the property "indicator.children.0.color" of "on" is "#ffcc00"
