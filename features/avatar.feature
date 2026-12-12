# Sources: docs/DESIGN.md (Avatar); daisyUI's avatar (https://daisyui.com/components/avatar/),
# shadcn/ui's avatar (https://ui.shadcn.com/docs/components/avatar)
@ljos-only
Feature: Avatar
  An avatar shows a picture of someone, cut to a circle, a rounded square or
  a square, or the initials of their name while there is no picture. A screen
  reader reads a picture named by the name, with whether they are online. A
  group of avatars overlaps and counts the ones it does not show. The
  picture fades in once it has loaded; nothing moves, so with reduced motion
  it still fades.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: Without a picture it shows the initials of the first and the last name
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 200; height: 200
          Avatar { objectName: "ada"; name: "Ada King Lovelace" }
          Avatar { objectName: "one"; x: 60; name: "plato" }
          Avatar { objectName: "none"; x: 120; name: "" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "initials" of "ada" is "AL"
    And the property "initials" of "one" is "P"
    And the property "initials" of "none" is ""
    And the property "showsPicture" of "ada" is false

  Scenario: A screen reader reads a picture named by the name and the status
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 200; height: 200
          Avatar { name: "Grace Hopper"; status: "online" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "image" named "Grace Hopper (online)"

  Scenario: The picture is cut to a circle
    Given a 40 by 40 image file "red.png" filled with "#ff0000"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Rectangle {
          width: 100; height: 100
          fill: "#ffffff"
          Avatar { objectName: "a"; name: "Red"; source: url("red.png") }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "showsPicture" of "a" is true
    And the pixel at 20, 20 of the window is within 8 of "#ff0000"
    And the pixel at 1, 1 of the window is not "#ff0000"

  Scenario: A missing picture leaves the initials
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 200; height: 200
          Avatar { objectName: "a"; name: "Ada Lovelace"; source: url("missing.png") }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "showsPicture" of "a" is false
    And the property "pictureOpacity" of "a" is 0

  Scenario: With reduced motion the picture still fades in
    Given the system setting "reduced motion" is true
    And a 40 by 40 image file "red.png" filled with "#ff0000"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 200; height: 200
          Avatar { objectName: "a"; name: "Red"; source: url("red.png") }
      }
      """
    When "Main.ljos" is loaded
    And 60 milliseconds pass
    Then the property "showsPicture" of "a" is true
    And the property "pictureOpacity" of "a" is at most 0.95
    When 500 milliseconds pass
    Then the property "pictureOpacity" of "a" is 1

  Scenario: A group shows at most so many and counts the rest
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          AvatarGroup {
              objectName: "team"
              label: "Team"
              max: 3
              names: ["Ada Lovelace", "Grace Hopper", "Alan Turing", "Edsger Dijkstra", "Barbara Liskov"]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Team"
    And the "image" named "Ada Lovelace" is inside the "group" named "Team"
    And the "image" named "2 more" is inside the "group" named "Team"
    And the property "shown" of "team" is 3
    And the property "initials" of "team-2" is "AT"
    And the property "x" of "team-1" is 30

  Scenario: A named theme restyles the initials
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 200; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Avatar { objectName: "a"; name: "Ada"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "children.1.children.0.fill" of "a" is "#605dff"

  Rule: A using file changes how an avatar looks without an edit to it

    Scenario: An avatar takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 200; height: 200
            Avatar {
                objectName: "ada"; name: "Ada Lovelace"; ring: "primary"
                ground: "#0e7c66"; ink: "#ffffff"; line: "#ff8800"; radius: 6
                font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.1.children.0.fill" of "ada" is "#0e7c66"
      And the property "children.1.children.0.radius" of "ada" is 6
      And the property "children.1.children.2.radius" of "ada" is 6
      And the property "children.1.children.0.children.0.color" of "ada" is "#ffffff"
      And the property "children.1.children.0.children.0.font.weight" of "ada" is 700
      And the property "children.0.border.color" of "ada" is "#ff8800"
