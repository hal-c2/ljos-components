# Sources: docs/DESIGN.md (Toggle, Toggle group, Swap); shadcn/ui's toggle
# (https://ui.shadcn.com/docs/components/toggle) and toggle group
# (https://ui.shadcn.com/docs/components/toggle-group); daisyUI's swap
# (https://daisyui.com/components/swap/)
@ljos-only
Feature: Toggle, toggle group and swap
  A toggle is a button that stays pressed until pressed again; a screen
  reader reads a button that is checked or not. A toggle group joins a row
  of them: one on at a time, read as radio buttons, or any number. A swap
  changes one mark for another, turning as it does; with reduced motion
  the marks only cross-fade, and a toggle's ground fades in either way. A
  named theme colours them.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A click turns a toggle on and a screen reader reads it checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Toggle { objectName: "t"; text: "Favourite"; iconName: "star"; square: true }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Favourite" is not checked
    When the user clicks the "button" "Favourite"
    Then the "button" named "Favourite" is checked
    And the property "checked" of "t" is true

  Scenario: Space and a screen reader flip it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Toggle { objectName: "t"; text: "Wrap"; variant: "outline" }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Space"
    Then the property "checked" of "t" is true
    When an assistive technology asks the "button" named "Wrap" to press
    Then the property "checked" of "t" is false

  Scenario: Its ground fades in, with reduced motion too
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Toggle { objectName: "t"; text: "Wrap" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Wrap"
    And 40 milliseconds pass
    Then the property "shownOn" of "t" is at least 0.05
    And the property "shownOn" of "t" is at most 0.95
    When 400 milliseconds pass
    Then the property "shownOn" of "t" is 1

  Scenario: A toggle group of one choice reads as radio buttons
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          ToggleGroup { objectName: "g"; label: "View"; model: ["Day", "Week", "Month"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "View"
    And the "radiobutton" named "Day" is checked
    When the user clicks the "radiobutton" "Month"
    Then the "radiobutton" named "Month" is checked
    And the "radiobutton" named "Day" is not checked
    And the property "currentIndex" of "g" is 2

  Scenario: A toggle group of many keeps each on
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          ToggleGroup { objectName: "g"; label: "Marks"; model: ["Star", "Pin", "Lock"]; icons: ["star", "pin", "lock"]; multiple: true; square: true }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Lock"
    And the user clicks the "button" "Star"
    Then the "button" named "Star" is checked
    And the "button" named "Lock" is checked
    And the "button" named "Pin" is not checked
    And the property "selection" of "g" is [0, 2]
    When the user clicks the "button" "Lock"
    Then the property "selection" of "g" is [0]

  Scenario: A joined group rounds only its outer corners
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          ToggleGroup { objectName: "g"; label: "View"; model: ["Day", "Week", "Month"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "joint" of "g-0" is "first"
    And the property "joint" of "g-1" is "middle"
    And the property "joint" of "g-2" is "last"

  Scenario: A swap turns one mark into the other
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Swap { objectName: "w"; text: "Dark mode"; iconOff: "sun"; iconOn: "moon" }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Dark mode" is not checked
    And the property "iconOn" of "w" is "moon"
    When the user clicks the "button" "Dark mode"
    And 40 milliseconds pass
    Then the property "turn" of "w" is at least 0.05
    And the property "turn" of "w" is at most 0.95
    When 600 milliseconds pass
    Then the "button" named "Dark mode" is checked
    And the property "turn" of "w" is 0
    And the property "shownOn" of "w" is 1

  Scenario: With reduced motion a swap only cross-fades
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Swap { objectName: "w"; text: "Dark mode"; iconOff: "sun"; iconOn: "moon" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Dark mode"
    And 40 milliseconds pass
    Then the property "turning" of "w" is false
    And the property "shownOn" of "w" is at least 0.05
    And the property "shownOn" of "w" is at most 0.95
    When 600 milliseconds pass
    Then the property "shownOn" of "w" is 1

  Scenario: A named theme colours a toggle that is on
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Toggle { objectName: "t"; text: "Wrap"; color: "primary"; checked: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "onGround" of "t" is "#605dff"

  Rule: A using file changes how a toggle or a swap looks without an edit to it

    Scenario: A toggle takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Toggle {
                objectName: "t"; text: "Wrap"; checked: true; variant: "outline"
                ground: "#0e7c66"; ink: "#ffffff"; line: "#ff8800"; radius: 2
                padding: 20; font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.children.0.fill" of "t" is "#0e7c66"
      And the property "background.border.color" of "t" is "#ff8800"
      And the property "background.topLeftRadius" of "t" is 2
      And the property "leftPadding" of "t" is 20
      And the property "contentItem.children.0.children.1.color" of "t" is "#ffffff"
      And the property "contentItem.children.0.children.1.font.weight" of "t" is 700

    Scenario: A toggle group gives its toggles its corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            ToggleGroup { objectName: "g"; model: ["Day", "Week"]; radius: 12 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.topLeftRadius" of "g-0" is 12
      And the property "background.topRightRadius" of "g-1" is 12

    Scenario: A swap takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Swap {
                objectName: "w"; text: "Mode"; textOff: "Off"; textOn: "On"
                ground: "#00ff00"; ink: "#ff0000"; radius: 2; font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "w" is "#00ff00"
      And the property "background.radius" of "w" is 2
      And the property "contentItem.children.0.children.1.color" of "w" is "#ff0000"
      And the property "contentItem.children.0.children.1.font.weight" of "w" is 700
