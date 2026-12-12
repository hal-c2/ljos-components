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
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Badge { text: "New"; color: "accent" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "New"

  Scenario: A card is a group named by its title, with the title a heading
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Plan"
    And the accessibility tree has a "heading" named "Plan"
    And the "button" named "Upgrade" is inside the "group" named "Plan"

  Scenario: A card given its own ground and ink reads its description on that ground
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Card {
              objectName: "card"
              width: 300
              title: "Plan"
              description: "Everything in one place."
              ground: "#0e7c66"
              ink: "#ffffff"
          }
      }
      """
    When "Main.ljos" is loaded
    # The description says less than the title, and still reads (4.5:1)
    # on the card's own green, not on the page's ground.
    Then the property "faint" of "card" is "#e9f3f1"

  Scenario: An error alert interrupts, an info alert does not
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the accessibility tree has a "alert" named "Not saved. The disk is full."
    And the accessibility tree has a "label" named "A new version is out."

  Scenario: A dash badge, alert and card draw their borders in dashes
    Given the file "Main.ljos":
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
    When "Main.ljos" is loaded
    Then the property "border.dash" of "badge" is [3, 3]
    And the property "border.width" of "badge" is 1
    And the property "border.dash" of "solid" is []
    And the property "border.dash" of "alert" is [3, 3]
    And the property "border.dash" of "card" is [3, 3]
    And the accessibility tree has a "label" named "Draft"

  Scenario: A spinner says it is loading
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Spinner {}
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "progressindicator" named "Loading"

  Scenario: With reduced motion a spinner stops turning and breathes instead
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Spinner { objectName: "spinner" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    Then the property "turning" of "spinner" is false
    And the property "breathing" of "spinner" is true

  Rule: A using file changes how a badge, a card, an alert or a spinner looks without an edit to it

    Scenario: A badge takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Badge {
                objectName: "tag"; text: "Beta"; iconName: "star"; variant: "outline"
                ground: "#0e7c66"; ink: "#ffffff"; line: "#123456"; radius: 2
                padding: 12; font.weight: Font.Bold; font.pixelSize: 15
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "tag" is "#0e7c66"
      And the property "border.color" of "tag" is "#123456"
      And the property "radius" of "tag" is 2
      And the property "children.0.children.0.color" of "tag" is "#ffffff"
      And the property "children.0.children.1.color" of "tag" is "#ffffff"
      And the property "children.0.children.1.font.weight" of "tag" is 700
      And the property "children.0.children.1.font.pixelSize" of "tag" is 15
      And the property "children.0.x" of "tag" is 12

    Scenario: A card takes its own colours, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Card {
                objectName: "card"; title: "Storage"; description: "Nearly full"
                ground: "#0e7c66"; ink: "#ffffff"; faint: "#dddddd"; line: "#123456"
                radius: 4; padding: 8; font.pixelSize: 22; font.family: "Serif"
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "card" is "#0e7c66"
      And the property "border.color" of "card" is "#123456"
      And the property "radius" of "card" is 4
      And the property "children.1.x" of "card" is 8
      And the property "children.1.children.0.color" of "card" is "#ffffff"
      And the property "children.1.children.0.font.pixelSize" of "card" is 22
      And the property "children.1.children.1.color" of "card" is "#dddddd"
      And the property "children.1.children.1.font.family" of "card" is "Serif"

    Scenario: An alert takes its own colours, icon, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 200
            Alert {
                objectName: "alert"; width: 480; color: "warning"; title: "Low space"; text: "Free 2 GB."
                ground: "#0e7c66"; ink: "#ffffff"; mark: "#ffcc00"; line: "#123456"
                radius: 0; padding: 10; iconName: "bell"; font.pixelSize: 16
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "alert" is "#0e7c66"
      And the property "border.color" of "alert" is "#123456"
      And the property "radius" of "alert" is 0
      And the property "children.0.x" of "alert" is 10
      And the property "children.0.children.0.color" of "alert" is "#ffcc00"
      And the property "children.0.children.0.name" of "alert" is "bell"
      And the property "children.0.children.1.children.0.color" of "alert" is "#ffffff"
      And the property "children.0.children.1.children.1.font.pixelSize" of "alert" is 16

    Scenario: A spinner takes its own colour and mark
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Spinner { objectName: "spinner"; ink: "#0e7c66"; iconName: "loader" }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.color" of "spinner" is "#0e7c66"
      And the property "children.0.name" of "spinner" is "loader"
