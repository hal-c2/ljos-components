# Sources: docs/DESIGN.md (Empty); shadcn's Empty (https://ui.shadcn.com/docs/components/empty)
@ljos-only
Feature: Empty
  An empty view says why there is nothing and what to do: a screen reader
  reads a group named by the title, the title a heading and the reason a
  line in it, and the actions press as buttons do. While loading a spinner
  turns; with reduced motion it breathes instead of turning. A named theme
  colours the main action.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the title as a heading and why
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          Empty { width: 500; title: "No messages"; description: "New mail lands here."; actionText: "Compose" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "No messages"
    And the "heading" named "No messages" is inside the "group" named "No messages"
    And the "label" named "New mail lands here." is inside the "group" named "No messages"
    And the "button" named "Compose" is inside the "group" named "No messages"

  Scenario: The actions say which was pressed
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 500; height: 400
          property string pressed: ""
          Empty {
              width: 500; title: "No projects"
              actionText: "New project"; secondaryActionText: "Import"
              onActionTriggered: root.pressed = "new"
              onSecondaryActionTriggered: root.pressed = "import"
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Import"
    Then the property "pressed" of "root" is "import"
    When the user clicks the "button" "New project"
    Then the property "pressed" of "root" is "new"

  Scenario: While loading a spinner turns
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          Empty { objectName: "e"; width: 500; status: "loading"; title: "Loading" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "turning" of "e-spinner" is true
    And the accessibility tree has a "progressindicator" named "Loading"

  Scenario: With reduced motion the spinner breathes instead of turning
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          Empty { objectName: "e"; width: 500; status: "loading"; title: "Loading" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "turning" of "e-spinner" is false
    And the property "breathing" of "e-spinner" is true

  Scenario: A named theme colours the main action
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Empty { objectName: "e"; width: 500; color: "success"; title: "Nothing"; actionText: "Add" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ground" of "e-action" is "#00d390"

  Rule: A using file changes how an empty state looks without an edit to it

    Scenario: An empty state takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 400
            Empty {
                objectName: "e"; bordered: true; title: "Nothing"; description: "Why"
                ground: "#fff8e6"; line: "#aa5500"; ink: "#112233"; muted: "#776655"
                radius: 4; padding: 10; font.weight: Font.Black
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "e" is "#fff8e6"
      And the property "background.border.color" of "e" is "#aa5500"
      And the property "background.radius" of "e" is 4
      And the property "leftPadding" of "e" is 10
      And the property "color" of "title" is "#112233"
      And the property "font.weight" of "title" is 900
      And the property "color" of "description" is "#776655"
