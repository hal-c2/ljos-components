# Sources: docs/DESIGN.md (Tabs); daisyUI's tab (https://daisyui.com/components/tab/),
# shadcn/ui's tabs (https://ui.shadcn.com/docs/components/tabs),
# WAI-ARIA tabs pattern (https://www.w3.org/WAI/ARIA/apg/patterns/tabs/)
@ljos-only
Feature: Tabs
  Tabs are a strip of tabs, one of them current, in daisyUI's three styles:
  border, lift and box. A click chooses a tab, a screen reader reads a tab
  list of tabs and which one is chosen, and a named theme restyles it. The
  mark of the current tab slides to the one chosen; with reduced motion it
  does not move, the old tab's mark fades out as the new one's fades in.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a tab list of tabs, the current one checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Tabs { objectName: "tabs"; label: "Settings"; model: ["Account", "Password"] }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "tablist" named "Settings"
    And the "tab" named "Account" is inside the "tablist" named "Settings"
    And the "tab" named "Account" is selected
    And the "tab" named "Password" is not selected

  Scenario: A click chooses a tab
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          objectName: "root"
          property int chosen: -1
          Tabs {
              objectName: "tabs"
              model: ["Account", "Password", "Billing"]
              onActivated: (index: int) => parent.chosen = index
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "tab" "Billing"
    Then the property "currentIndex" of "tabs" is 2
    And the property "chosen" of "root" is 2
    And the property "checked" of "tabs-2" is true
    And the property "checked" of "tabs-0" is false

  Scenario: The arrow keys choose the next and the previous tab
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Tabs { objectName: "tabs"; model: ["Account", "Password"] }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Right"
    Then the property "currentIndex" of "tabs" is 1
    And the property "activeFocus" of "tabs-1" is true
    When the user presses "Left"
    Then the property "currentIndex" of "tabs" is 0

  Scenario: The mark slides to the tab chosen
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Tabs { objectName: "tabs"; model: ["Account", "Password", "Billing"] }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "sliding" of "tabs" is true
    And the property "contentItem.highlightItem.x" of "tabs" is 0
    When the user clicks the "tab" "Billing"
    And 50 milliseconds pass
    Then the property "contentItem.highlightItem.x" of "tabs" is at least 5
    And the property "contentItem.highlightItem.x" of "tabs" is at most 185
    When 300 milliseconds pass
    Then the property "x" of "tabs-2" is within 0.5 of 190.05
    And the property "contentItem.highlightItem.x" of "tabs" is within 0.5 of 190.05

  Scenario: With reduced motion the mark does not move; the tabs' own marks cross-fade
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Tabs { objectName: "tabs"; model: ["Account", "Password", "Billing"] }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "sliding" of "tabs" is false
    And the property "markOpacity" of "tabs-0" is 1
    When the user clicks the "tab" "Billing"
    And 50 milliseconds pass
    Then the property "markOpacity" of "tabs-2" is at least 0.05
    And the property "markOpacity" of "tabs-2" is at most 0.95
    And the property "markOpacity" of "tabs-0" is at least 0.05
    When 300 milliseconds pass
    Then the property "markOpacity" of "tabs-2" is 1
    And the property "markOpacity" of "tabs-0" is 0

  Scenario Outline: Each style draws the strip its own way
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          Tabs { objectName: "tabs"; model: ["Account", "Password"]; variant: "<variant>" }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "sliding" of "tabs" is <sliding>
    And the property "background.fill" of "tabs" is "<strip>"
    And the property "background.fill" of "tabs-0" is "<tab>"

    Examples:
      | variant | sliding | strip     | tab       |
      | border  | true    | #00000000 | #00000000 |
      | lift    | false   | #00000000 | #f8f9fa   |
      | box     | true    | #fcfdfd   | #00000000 |

  Scenario: A named theme restyles the tabs
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Tabs { objectName: "tabs"; model: ["Account", "Password"]; variant: "box"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    And 300 milliseconds pass
    Then the property "contentItem.highlightItem.children.0.fill" of "tabs" is "#605dff"

  Rule: A using file changes how tabs look without an edit to them

    Scenario: A strip takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Column {
            width: 400; height: 300
            Tabs {
                objectName: "t"; model: ["Day", "Week"]; currentIndex: 0; variant: "box"
                ink: "#0e7c66"; faint: "#999999"; mark: "#ffcc00"; ground: "#fff8e7"
                radius: 0; padding: 20; font.pixelSize: 18
            }
            Tabs { objectName: "u"; model: ["Day"]; line: "#123456" }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "t" is "#fff8e7"
      And the property "background.radius" of "t" is 0
      And the property "contentItem.highlightItem.children.0.fill" of "t" is "#ffcc00"
      And the property "contentItem.children.1.color" of "t-0" is "#0e7c66"
      And the property "contentItem.children.1.color" of "t-1" is "#999999"
      And the property "contentItem.children.1.font.pixelSize" of "t-0" is 18
      And the property "leftPadding" of "t-0" is 20
      And the property "background.children.0.fill" of "u" is "#123456"

    Scenario: A strip's tabs are drawn by the app's own delegate
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Controls
        import Ljos.Components
        Item {
            width: 400; height: 300
            Tabs {
                model: ["Day", "Week"]
                delegate: TabButton {
                    required property string modelData
                    required property int index
                    objectName: "own-" + index
                    text: modelData + "!"
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "text" of "own-1" is "Week!"
