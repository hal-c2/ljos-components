# Sources: docs/DESIGN.md (Filter); daisyUI's filter
# (https://daisyui.com/components/filter/)
@ljos-only
Feature: Filter
  A filter is a row of choices that narrows to the one picked: the others
  shrink a little and fade away, and a button to show them all again takes
  the row's start. A screen reader reads a group of radio buttons. With
  reduced motion the others only fade. A named theme colours the one picked.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a group of radio buttons, none checked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS", "Windows"] }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Platform"
    And the "radiobutton" named "Linux" is not checked
    And the "radiobutton" named "Windows" is not checked
    And the accessibility tree has no "button" named "Show all"

  Scenario: Picking one hides the others, and the reset button shows them again
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS", "Windows"] }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "macOS"
    Then the property "currentIndex" of "f" is 1
    And the "radiobutton" named "macOS" is checked
    When 400 milliseconds pass
    Then the accessibility tree has no "radiobutton" named "Linux"
    And the accessibility tree has no "radiobutton" named "Windows"
    And the accessibility tree has a "button" named "Show all"
    When the user clicks the "button" "Show all"
    Then the property "currentIndex" of "f" is -1
    When 400 milliseconds pass
    Then the accessibility tree has a "radiobutton" named "Linux"
    And the accessibility tree has a "radiobutton" named "Windows"
    And the accessibility tree has no "button" named "Show all"

  Scenario: A click on the one picked shows them all again
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Size"; model: ["Small", "Large"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Small"
    Then the property "currentIndex" of "f" is -1
    And the "radiobutton" named "Small" is not checked
    When 400 milliseconds pass
    Then the accessibility tree has a "radiobutton" named "Large"

  Scenario: A screen reader picks one
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS"] }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "radiobutton" named "Linux" to press
    Then the property "currentIndex" of "f" is 0

  Scenario: The others shrink and fade as they go
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS"] }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Linux"
    And 40 milliseconds pass
    Then the property "going" of "f-1" is at least 0.05
    And the property "going" of "f-1" is at most 0.95
    And the property "scale" of "f-1" is at most 0.99
    When 400 milliseconds pass
    Then the property "going" of "f-1" is 1

  Scenario: With reduced motion the others fade without shrinking
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS"] }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Linux"
    And 40 milliseconds pass
    Then the property "going" of "f-1" is at least 0.05
    And the property "going" of "f-1" is at most 0.95
    And the property "scale" of "f-1" is 1
    When 400 milliseconds pass
    Then the property "going" of "f-1" is 1

  Scenario: A named theme colours the one picked
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Filter { objectName: "f"; label: "Platform"; model: ["Linux", "macOS"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "onGround" of "f-0" is "#605dff"

  Rule: A using file changes how a filter looks without an edit to it

    Scenario: A filter takes its choices' variant, its gap and its reset button's corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 100
            Filter {
                objectName: "f"; label: "Size"; model: ["S", "M", "L"]; currentIndex: 1
                variant: "soft"; spacing: 2; reset.radius: 0
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "variant" of "f-0" is "soft"
      And the property "spacing" of "f" is 2
      And the property "background.topLeftRadius" of "f-reset" is 0

    Scenario: A filter's choices are replaced by the app's own, and still pick
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 500; height: 100
            Filter {
                id: pick
                objectName: "f"; label: "Size"; model: ["S", "M", "L"]
                delegate: Component {
                    Button {
                        required property string modelData
                        required property int index
                        objectName: "mine-" + index
                        text: modelData
                        variant: index === pick.currentIndex ? "solid" : "ghost"
                        onClicked: pick.pick(index)
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the user clicks the "button" "M"
      Then the property "currentIndex" of "f" is 1
      And the property "variant" of "mine-1" is "solid"
