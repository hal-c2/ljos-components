# Sources: docs/DESIGN.md (Theme controller); daisyUI's theme controller
# (https://daisyui.com/components/theme-controller/)
@ljos-only
Feature: Theme controller
  A theme controller picks the look's theme: a select of the named themes
  headed by the system's own look, or one button between a light theme and
  a dark one. Picking one restyles everything at once, and a theme set
  elsewhere shows in it. A screen reader reads a combo box, or a button
  that is checked while the dark theme shows. The button turns as it
  swaps; with reduced motion its marks only cross-fade.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: The keys pick a theme from the select, and everything restyles
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 500
          readonly property string theme: Look.theme
          readonly property color ground: Look.base100
          ThemeController { objectName: "c"; width: 300; themes: ["light", "dark", "cupcake"] }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "combobox" named "Theme"
    And the property "currentText" of "c" is "System"
    When the user presses "Tab"
    And the user presses "Space"
    And the user presses "Down"
    And the user presses "Down"
    And the user presses "Return"
    Then the property "theme" of "root" is "dark"
    And the property "ground" of "root" is "#1d232a"
    And the property "currentText" of "c" is "Dark"

  Scenario: A theme set elsewhere shows in the select
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 500
          property Binding pick: Binding { target: Look; property: "theme"; value: "cupcake" }
          ThemeController { objectName: "c"; width: 300; themes: ["light", "dark", "cupcake"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "currentText" of "c" is "Cupcake"
    When 300 milliseconds pass
    Then the property "box.background.fill" of "c" is "#faf7f5"

  Scenario: A click on the swap names the dark theme, and a screen reader reads it checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 300; height: 200
          readonly property string theme: Look.theme
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          ThemeSwap { objectName: "w" }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Dark theme" is not checked
    When the user clicks the "button" "Dark theme"
    Then the property "theme" of "root" is "dark"
    And the "button" named "Dark theme" is checked
    When an assistive technology asks the "button" named "Dark theme" to press
    Then the property "theme" of "root" is "light"

  Scenario: The swap turns as it changes the theme
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          ThemeSwap { objectName: "w" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Dark theme"
    And 40 milliseconds pass
    Then the property "turning" of "w" is true
    And the property "turn" of "w" is at least 0.05
    And the property "turn" of "w" is at most 0.95
    When 600 milliseconds pass
    Then the property "turn" of "w" is 0

  Scenario: With reduced motion the swap only cross-fades
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "light" }
          ThemeSwap { objectName: "w" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Dark theme"
    And 40 milliseconds pass
    Then the property "turning" of "w" is false
    And the property "shownOn" of "w" is at least 0.05
    And the property "shownOn" of "w" is at most 0.95
    When 600 milliseconds pass
    Then the property "shownOn" of "w" is 1

  Scenario: A named theme restyles the swap
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          ThemeSwap { objectName: "w"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Dark theme" is checked
    # dark's primary, #605dff, lifted to read on its dark ground
    And the property "ink" of "w" is "#7c7cff"

  Rule: A using file changes how a theme controller looks without an edit to it

    Scenario: A theme controller calls its themes by the names given, at the size given
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 500
            ThemeController { objectName: "c"; width: 300; themes: ["light", "dark", "cupcake"]; names: ["Day", "Night"]; size: "sm" }
        }
        """
      When "Main.ljos" is loaded
      Then the property "model" of "c" is ["System", "Day", "Night", "Cupcake"]
      And the property "box.implicitHeight" of "c" is 32
