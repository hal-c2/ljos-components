# Sources: docs/DESIGN.md (Rating); daisyUI's rating
# (https://daisyui.com/components/rating/)
@ljos-only
Feature: Rating
  A rating is a row of stars the user picks a number of. A click on a star
  picks that many; the arrow keys and a screen reader move it, and a
  screen reader reads a slider at its value out of the stars. A star being
  lit pops up to its size as it fills; with reduced motion it only fades
  in. A named theme colours the stars.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the rating out of its stars
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { label: "Your rating"; value: 3 }
      }
      """
    When "Main.ljos" is loaded
    Then the "slider" named "Your rating" is at 3 in the range 0 to 5
    And the "slider" named "Your rating" is described as "3 of 5"

  Scenario: The stars are no stops of their own beside the slider
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { objectName: "r"; label: "Your rating"; value: 3 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "background.children.0.children.0.Accessible.ignored" of "r" is true
    And the object "r" is exposed as a "slider" named "Your rating"
    And the design audit does not report "a11y-unnamed-interactive"

  Scenario: A click on a star picks that many
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 300; height: 100
          property int told: -1
          Rating { objectName: "r"; label: "Your rating"; value: 1; onRated: (n: int) => root.told = n }
      }
      """
    When "Main.ljos" is loaded
    And the user presses the pointer at 100, 15
    And the user releases the pointer at 100, 15
    Then the property "value" of "r" is 4
    And the property "told" of "root" is 4

  Scenario: A click on the star already picked clears a clearable rating
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { objectName: "r"; label: "Your rating"; value: 1; clearable: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses the pointer at 10, 15
    And the user releases the pointer at 10, 15
    Then the property "value" of "r" is 0

  Scenario: The arrow keys and a screen reader move it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { objectName: "r"; label: "Your rating"; value: 2 }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Right"
    Then the property "value" of "r" is 3
    When an assistive technology asks the "slider" named "Your rating" to decrease
    Then the property "value" of "r" is 2

  Scenario: A star being lit pops up as it fills
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { objectName: "r"; label: "Your rating"; value: 1; focus: true }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "slider" named "Your rating" to increase
    And 40 milliseconds pass
    Then the property "pop" of "r-1" is at least 0.65
    And the property "pop" of "r-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "pop" of "r-1" is 1
    And the property "shown" of "r-1" is 1

  Scenario: With reduced motion a star only fades in
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 100
          Rating { objectName: "r"; label: "Your rating"; value: 1 }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "slider" named "Your rating" to increase
    And 40 milliseconds pass
    Then the property "pop" of "r-1" is 1
    And the property "shown" of "r-1" is at least 0.05
    And the property "shown" of "r-1" is at most 0.95
    When 400 milliseconds pass
    Then the property "shown" of "r-1" is 1

  Scenario: A named theme colours the stars
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 100
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Rating { objectName: "r"; label: "Your rating"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "lit" of "r" is "#605dff"

  Rule: A using file changes how a rating looks without an edit to it

    Scenario: A rating takes its own colours and gap
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 100
            Rating { objectName: "r"; label: "Taste"; value: 2; lit: "#e8590c"; unlit: "#f1e3d3"; spacing: 6 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.1.color" of "r-0" is "#e8590c"
      And the property "children.0.color" of "r-4" is "#f1e3d3"
      And the property "background.children.0.spacing" of "r" is 6

    Scenario: A rating's stars are replaced by the app's own, and still pick
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 300; height: 100
            Rating {
                id: rate
                objectName: "r"; label: "Taste"; value: 1
                delegate: Component {
                    Rectangle {
                        required property int modelData
                        objectName: "dot-" + modelData
                        anchors.fill: parent
                        fill: modelData < rate.litCount ? "#ff0000" : "#cccccc"
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "dot-0" is "#ff0000"
      And the property "fill" of "dot-1" is "#cccccc"
      When the user presses the pointer at 100, 15
      And the user releases the pointer at 100, 15
      Then the property "value" of "r" is 4
      And the property "fill" of "dot-3" is "#ff0000"
