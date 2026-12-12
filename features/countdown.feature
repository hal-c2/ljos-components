# Sources: docs/DESIGN.md (Countdown, Text rotate); daisyUI's countdown
# (https://daisyui.com/components/countdown/) and text-rotate
# (https://daisyui.com/components/text-rotate/)
@ljos-only
Feature: Countdown and text rotate
  A countdown shows a number whose changing digits roll up to the next; with
  reduced motion they fade where they are. A screen reader reads the label
  and the number. Words that take turns roll in every interval, wait while
  the pointer is over them, stop when hidden, and a screen reader reads them
  all at once. A named theme colours them.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the label and the number, with zeros in front
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Countdown { value: 7; digits: 2; label: "Seconds" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "Seconds 07"

  Scenario: Only the digit that changes rolls up to the next
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Countdown { objectName: "c"; value: 17; digits: 2 }
      }
      """
    When "Main.ljos" is loaded
    And the property "value" of "c" is set to 18
    And 80 milliseconds pass
    Then the property "changing" of "c-1" is true
    And the property "below" of "c-1" is at least 0.05
    And the property "below" of "c-1" is at most 0.95
    And the property "changing" of "c-0" is false
    When 400 milliseconds pass
    Then the property "below" of "c-1" is 0
    And the property "was" of "c-1" is "8"
    And the property "changing" of "c-1" is false

  Scenario: With reduced motion a changing digit fades where it is
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Countdown { objectName: "c"; value: 3 }
      }
      """
    When "Main.ljos" is loaded
    And the property "value" of "c" is set to 2
    And 80 milliseconds pass
    Then the property "rolling" of "c" is false
    And the property "below" of "c-0" is 0
    And the property "progress" of "c-0" is at least 0.05
    And the property "progress" of "c-0" is at most 0.95
    When 400 milliseconds pass
    Then the property "progress" of "c-0" is 1
    And the property "was" of "c-0" is "2"

  Scenario: Words take turns, and a screen reader reads them all
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          TextRotate { objectName: "r"; interval: 500; words: ["designers", "teams", "agents"] }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "designers, teams, agents"
    And the property "word" of "r" is "designers"
    When 600 milliseconds pass
    Then the property "word" of "r" is "teams"
    When 500 milliseconds pass
    Then the property "word" of "r" is "agents"
    When 500 milliseconds pass
    Then the property "word" of "r" is "designers"

  Scenario: They wait while the pointer is over them, and stop when hidden
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          TextRotate { objectName: "r"; interval: 500; words: ["designers", "teams"] }
      }
      """
    When "Main.ljos" is loaded
    And the user moves the pointer to 10, 8
    Then the property "paused" of "r" is true
    When 1200 milliseconds pass
    Then the property "word" of "r" is "designers"
    When the user moves the pointer to 300, 250
    And 600 milliseconds pass
    Then the property "word" of "r" is "teams"
    When the property "visible" of "r" is set to false
    Then the property "turning" of "r" is false

  Scenario: With reduced motion the next word fades in where the last was
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          TextRotate { objectName: "r"; interval: 500; words: ["designers", "teams"] }
      }
      """
    When "Main.ljos" is loaded
    And 580 milliseconds pass
    Then the property "word" of "r" is "teams"
    And the property "below" of "r-word" is 0
    And the property "progress" of "r-word" is at least 0.05
    And the property "progress" of "r-word" is at most 0.95

  Scenario: A named theme colours them
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Countdown { objectName: "c"; value: 5; color: "success" }
          TextRotate { objectName: "r"; y: 100; words: ["a", "b"]; color: "error" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ink" of "c" is "#00d390"
    And the property "ink" of "r" is "#ff627d"

  Rule: A using file changes how a countdown or rotating words look without an edit to them

    Scenario: A countdown and rotating words take their own colour and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Countdown { objectName: "c"; value: 7; ink: "#123456"; font.pixelSize: 20; font.weight: Font.Light }
            TextRotate {
                objectName: "r"; y: 100; words: ["a", "b"]
                ink: "#654321"; font.pixelSize: 22; font.weight: Font.Black
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "color" of "c-0" is "#123456"
      And the property "font.pixelSize" of "c-0" is 20
      And the property "font.weight" of "c-0" is 300
      And the property "color" of "r-word" is "#654321"
      And the property "font.pixelSize" of "r-word" is 22
      And the property "font.weight" of "r-word" is 900
