# Sources: docs/DESIGN.md (Badge, Card, Alert, Spinner); daisyUI's badge, card and alert
# (https://daisyui.com/components/), shadcn/ui's badge, card and alert (https://ui.shadcn.com/docs/components)
@ljos-only
Feature: Badges, cards, alerts and spinners
  What only shows something still tells a screen reader what it shows:
  a badge its text, a card its title over what it holds, an urgent alert
  interrupts and a quiet one does not, and a spinner says it is loading.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A badge reads as its text
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Badge { text: "New"; color: "accent" }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "label" named "New"

  Scenario: A card is a group named by its title, with the title a heading
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Card {
              width: 300
              title: "Plan"
              description: "Pro, monthly"
              Button { text: "Upgrade"; color: "primary" }
          }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "group" named "Plan"
    And the accessibility tree has a "heading" named "Plan"
    And the "button" named "Upgrade" is inside the "group" named "Plan"

  Scenario: An error alert interrupts, an info alert does not
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Layout
      import Ljos.Components
      Column {
          width: 400; height: 300
          Alert { width: 380; color: "error"; title: "Not saved"; text: "The disk is full." }
          Alert { width: 380; color: "info"; text: "A new version is out." }
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "alert" named "Not saved. The disk is full."
    And the accessibility tree has a "label" named "A new version is out."

  Scenario: A dash badge, alert and card draw their borders in dashes
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Layout
      import Ljos.Components
      Column {
          objectName: "root"
          width: 400; height: 400
          Badge { objectName: "badge"; text: "Draft"; color: "info"; variant: "dash" }
          Badge { objectName: "solid"; text: "New"; color: "info" }
          Alert { objectName: "alert"; width: 380; color: "info"; variant: "dash"; text: "Kept here only." }
          Card { objectName: "card"; width: 300; dashed: true; title: "New project" }
      }
      """
    When "Main.qml" is loaded
    Then the property "border.dash" of "badge" is [3, 3]
    And the property "border.width" of "badge" is 1
    And the property "border.dash" of "solid" is []
    And the property "border.dash" of "alert" is [3, 3]
    And the property "border.dash" of "card" is [3, 3]
    And the accessibility tree has a "label" named "Draft"

  Scenario: A spinner says it is loading
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Spinner {}
      }
      """
    When "Main.qml" is loaded
    Then the accessibility tree has a "progressindicator" named "Loading"

  Scenario: With reduced motion a spinner stops turning and breathes instead
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Spinner { objectName: "spinner" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    Then the property "turning" of "spinner" is false
    And the property "breathing" of "spinner" is true
