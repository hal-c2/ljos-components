# Sources: docs/DESIGN.md (Combobox), docs/design/motion.md;
# shadcn/ui's combobox (https://ui.shadcn.com/docs/components/combobox)
@ljos-only
Feature: Combobox
  A combobox is a field to type in with a list of options under it. What
  is typed filters the list, those that start with it first; Up and Down
  move along it, Return or a click picks one and puts its label in the
  field, and Escape closes the list and puts back the label picked
  before. A screen reader hears an editable combo box that says whether
  its list is open, and a list box whose current option is selected.
  With reduced motion the list fades in and does not grow.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Controls
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string got: ""
          Combobox {
              objectName: "combo"
              x: 20; y: 20
              label: "Fruit"
              options: [{ value: "apple", label: "Apple" },
                        { value: "pine", label: "Pineapple" },
                        { value: "grape", label: "Grape" },
                        { value: "blood", label: "Blood orange" },
                        { value: "orange", label: "Orange" }]
              onPicked: (value: string) => root.got = value
          }
          Button { y: 300; text: "Elsewhere" }
      }
      """

  Scenario: The field reads as an editable combo box that opens a list box
    When "Main.ljos" is loaded
    Then the accessibility tree has a "editablecombobox" named "Fruit"
    And the "editablecombobox" named "Fruit" is not expanded
    When the user clicks the "editablecombobox" "Fruit"
    And the user presses "Down"
    And 300 milliseconds pass
    Then the "editablecombobox" named "Fruit" is expanded
    And the accessibility tree has a "listbox" named "Fruit"
    And the "listboxoption" named "Apple" is inside the "listbox" named "Fruit"
    And the "listboxoption" named "Apple" is selected
    And the "listboxoption" named "Grape" is not selected

  Scenario Outline: A combobox without a label is named by the name set on it, or by its placeholder
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Combobox { objectName: "other"; options: [{ value: "apple", label: "Apple" }]; <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "editablecombobox" named "<name>"
    And the "editablecombobox" named "<name>" is described as "<described>"
    When the user clicks the "editablecombobox" "<name>"
    And the user presses "Down"
    And 300 milliseconds pass
    Then the accessibility tree has a "listbox" named "<name>"

    Examples:
      | given                                                   | name       | described  |
      | Accessible.name: "Fruit"; placeholderText: "Any fruit"  | Fruit      | Any fruit  |
      | placeholderText: "Any fruit"                            | Any fruit  |            |
      | label: "Fruit"; placeholderText: "Any fruit"            | Fruit      | Any fruit  |

  Scenario: Typing filters the list, the options that start with it first
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user types "or"
    And 300 milliseconds pass
    Then the property "open" of "combo" is true
    And the property "shown" of "combo" is [4, 3]
    When the user presses "Backspace"
    And the user presses "Backspace"
    And the user types "ap"
    Then the property "shown" of "combo" is [0, 1, 2]
    When the user types "pl"
    Then the property "shown" of "combo" is [0, 1]
    When the user types "x"
    Then the property "shown" of "combo" is []
    And the accessibility tree has a "label" named "No results."

  Scenario: Return picks the option the arrows are on
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user types "or"
    And the user presses "Down"
    And the user presses "Return"
    Then the property "got" of "root" is "blood"
    And the property "text" of "combo" is "Blood orange"
    And the property "open" of "combo" is false

  Scenario: Up from the first option wraps round to the last
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user presses "Down"
    And the user presses "Up"
    And the user presses "Return"
    Then the property "got" of "root" is "orange"

  Scenario: A click on an option picks it, and the list then marks it
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user types "gr"
    And 300 milliseconds pass
    And the user clicks the "listboxoption" "Grape"
    Then the property "got" of "root" is "grape"
    And the property "text" of "combo" is "Grape"
    When the user presses "Down"
    And 300 milliseconds pass
    Then the property "shown" of "combo" is [0, 1, 2, 3, 4]
    And the "listboxoption" named "Grape" is checked

  Scenario: Escape closes the list and puts the picked label back
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user types "gr"
    And the user presses "Return"
    And the user types "x"
    Then the property "text" of "combo" is "Grapex"
    When the user presses "Escape"
    Then the property "text" of "combo" is "Grape"
    And the property "open" of "combo" is false
    And the property "value" of "combo" is "grape"

  Scenario: Leaving the field puts the picked label back
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user types "zz"
    And the user clicks the "button" "Elsewhere"
    Then the property "text" of "combo" is ""
    And the property "open" of "combo" is false

  Scenario: The list grows in a little as it fades in
    When "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user presses "Down"
    And 30 milliseconds pass
    Then the property "scale" of "options" is at most 0.995
    And the property "opacity" of "options" is at most 0.99

  Scenario: With reduced motion the list only fades in
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "editablecombobox" "Fruit"
    And the user presses "Down"
    And 30 milliseconds pass
    Then the property "scale" of "options" is 1
    And the property "opacity" of "options" is at most 0.99

  Scenario: A named theme restyles the field
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Combobox {
              objectName: "combo"
              label: "Fruit"
              options: [{ value: "a", label: "A" }]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "background.fill" of "combo" is "#1d232a"

  Rule: A using file changes how a combobox looks without an edit to it

    Scenario: A combobox takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            Combobox {
                objectName: "combo"
                x: 20; y: 20
                options: [{ value: "a", label: "Apple" }, { value: "b", label: "Banana" }]
                ground: "#102030"
                ink: "#ff0000"
                line: "#abcdef"
                radius: 3
                boxRadius: 5
                font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      And the method "show" of "combo" is called
      And 300 milliseconds pass
      Then the property "background.fill" of "combo" is "#102030"
      And the property "background.border.color" of "combo" is "#abcdef"
      And the property "background.radius" of "combo" is 3
      And the property "color" of "combo" is "#ff0000"
      And the property "background.fill" of "options" is "#102030"
      And the property "background.border.color" of "options" is "#abcdef"
      And the property "background.radius" of "options" is 5
      And the property "contentItem.children.0.color" of "combo-0" is "#ff0000"
      And the property "contentItem.children.0.font.pixelSize" of "combo-0" is 20

    Scenario: A combobox's options are drawn by the app's own delegate
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 400; height: 400
            Combobox {
                id: combo
                objectName: "combo"
                options: [{ value: "a", label: "Apple" }, { value: "b", label: "Banana" }]
                delegate: Component {
                    Text {
                        required property int modelData
                        required property int index
                        objectName: `own-${index}`
                        text: combo.options[modelData]?.value ?? ""
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the method "show" of "combo" is called
      And 300 milliseconds pass
      Then the property "text" of "own-1" is "b"
