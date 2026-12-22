# Sources: docs/DESIGN.md (Select); daisyUI's select (https://daisyui.com/components/select/),
# shadcn/ui's select (https://ui.shadcn.com/docs/components/select)
@ljos-only
Feature: Select
  A select chooses one of a list. The keys open it and move through it, a
  screen reader reads it as a combo box named by its label, an error is
  read with it, and a named theme restyles it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A select is a combo box named by its label, its error read with it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { width: 300; label: "Country"; model: ["Iceland", "Norway"]; error: "Pick one" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "combobox" named "Country"
    And the "combobox" named "Country" is described as "Pick one"

  Scenario Outline: A select without a label is named by the name set on it, or by its placeholder
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { width: 300; model: ["Iceland", "Norway"]; currentIndex: -1; <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "combobox" named "<name>"
    And the accessibility tree has no "group" named "<name>"
    And the design audit does not report "a11y-unnamed-interactive"

    Examples:
      | given                                            | name        |
      | Accessible.name: "Country"                       | Country     |
      | Accessible.name: "Country"; placeholder: "Any"   | Country     |
      | label: "Country"; placeholder: "Any"             | Country     |
      | Accessible.name: "Home"; label: "Country"        | Home        |
      | placeholder: "Any country"                       | Any country |

  Scenario: A select with no name of any kind is still an error
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { width: 300; model: ["Iceland", "Norway"] }
      }
      """
    When "Main.ljos" is loaded
    Then the design audit reports "a11y-unnamed-interactive"

  Scenario: The keys open the list and choose a row
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          objectName: "root"
          property int chosen: -1
          Select {
              objectName: "country"
              width: 300
              label: "Country"
              model: ["Iceland", "Norway", "Faroe Islands"]
              box.focus: true
              onActivated: (index: int) => parent.chosen = index
          }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    And the user presses "Down"
    And the user presses "Return"
    Then the property "chosen" of "root" is 1
    And the property "currentText" of "country" is "Norway"

  Scenario: A click opens the list
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { objectName: "country"; width: 300; label: "Country"; model: ["Iceland", "Norway"] }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "combobox" "Country"
    Then the property "box.popup.visible" of "country" is true

  Scenario: The placeholder shows while nothing is chosen
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { objectName: "country"; width: 300; label: "Country"; placeholder: "Choose"; model: ["Iceland"]; currentIndex: -1 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "box.displayText" of "country" is "Choose"

  Scenario: With reduced motion the chevron does not turn as the list opens
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { objectName: "country"; width: 300; label: "Country"; model: ["Iceland", "Norway"] }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "combobox" "Country"
    And 300 milliseconds pass
    Then the property "box.popup.visible" of "country" is true
    And the property "box.indicator.rotation" of "country" is 0

  Scenario: Without reduced motion the chevron turns over as the list opens
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Select { objectName: "country"; width: 300; label: "Country"; model: ["Iceland", "Norway"] }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "combobox" "Country"
    And 300 milliseconds pass
    Then the property "box.indicator.rotation" of "country" is 180

  Scenario: A named theme restyles the select
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Select { objectName: "country"; width: 300; label: "Country"; model: ["Iceland"] }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "box.background.fill" of "country" is "#1d232a"

  Rule: A using file changes how a select looks without an edit to it

    Scenario: A select takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Select {
                objectName: "country"; width: 300; label: "Country"; model: ["Iceland"]; currentIndex: 0
                ground: "#fff8e7"; ink: "#0e7c66"; faint: "#999999"; line: "#123456"
                radius: 0; padding: 20; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "box.background.fill" of "country" is "#fff8e7"
      And the property "box.background.border.color" of "country" is "#123456"
      And the property "box.background.radius" of "country" is 0
      And the property "box.contentItem.color" of "country" is "#0e7c66"
      And the property "box.contentItem.font.pixelSize" of "country" is 18
      And the property "box.indicator.color" of "country" is "#999999"
      And the property "box.leftPadding" of "country" is 20

    Scenario: A select's parts are replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Select {
                objectName: "own"; width: 300; label: "Own"; model: ["A"]
                background: Rectangle { fill: "#123456" }
                indicator: Rectangle { width: 8; height: 8; fill: "#654321" }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "box.background.fill" of "own" is "#123456"
      And the property "box.indicator.fill" of "own" is "#654321"
