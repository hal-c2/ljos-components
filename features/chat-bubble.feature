# Sources: docs/DESIGN.md (Chat bubble); daisyUI's chat (https://daisyui.com/components/chat/)
@ljos-only
Feature: Chat bubble
  A chat bubble is one message: a screen reader reads who said it and what,
  described by when and what became of it. One's own sit at the end, the
  others' at the start, following the reading direction. A new message rises
  a little into place as it fades in; with reduced motion it only fades. A
  named theme colours the bubble.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads who said it and what, and when
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 300
          ChatBubble { width: 500; author: "Ada"; time: "12:45"; text: "Did it build?"; footer: "Seen" }
          ChatBubble { y: 120; width: 500; side: "end"; text: "It did." }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "Ada: Did it build?"
    And the "label" named "Ada: Did it build?" is described as "12:45, Seen"
    And the accessibility tree has a "label" named "It did."
    And the accessibility tree has no "label" named "Did it build?"

  Scenario: One's own sit at the end, and mirror with the page
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 300
          ChatBubble { objectName: "theirs"; width: 500; entering: false; text: "Hi" }
          ChatBubble { objectName: "mine"; y: 80; width: 500; entering: false; side: "end"; text: "Hello" }
          ChatBubble { objectName: "rtl"; y: 160; width: 500; entering: false; side: "end"; text: "Hello"
                       LayoutMirroring.enabled: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "atRight" of "theirs" is false
    And the property "atRight" of "mine" is true
    And the property "atRight" of "rtl" is false

  Scenario: A new message rises into place as it fades in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 300
          ChatBubble { objectName: "b"; width: 500; text: "New" }
      }
      """
    When "Main.ljos" is loaded
    And 60 milliseconds pass
    Then the property "rise" of "b" is at least 0.5
    And the property "rise" of "b" is at most 11.5
    And the property "shown" of "b" is at most 0.95
    When 400 milliseconds pass
    Then the property "rise" of "b" is 0
    And the property "shown" of "b" is 1

  Scenario: With reduced motion a new message only fades in
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 300
          ChatBubble { objectName: "b"; width: 500; text: "New" }
      }
      """
    When "Main.ljos" is loaded
    And 60 milliseconds pass
    Then the property "rise" of "b" is 0
    And the property "shown" of "b" is at least 0.05
    And the property "shown" of "b" is at most 0.95
    When 400 milliseconds pass
    Then the property "shown" of "b" is 1

  Scenario: A named theme colours the bubble
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          ChatBubble { objectName: "b"; width: 500; color: "success"; text: "Done" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ground" of "b" is "#00d390"

  Scenario: The tail grows out of the bubble's square corner
    The tail is a Shape item; Ljos.Design's corner radii, imported after
    Ljos.Ui, are Corners and do not take its name.
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Rectangle {
          width: 500; height: 300
          fill: "#ffffff"
          ChatBubble { y: 100 - height; width: 500; entering: false; text: "Hi"; ground: "#ff0000" }
          ChatBubble { y: 200 - height; width: 500; entering: false; text: "Hi"; ground: "#ff0000"; tail: false }
      }
      """
    When "Main.ljos" is loaded
    Then the pixel at 6, 98 of the window is within 8 of "#ff0000"
    And the pixel at 2, 198 of the window is "#ffffff"

  Rule: A using file changes how a chat bubble looks without an edit to it

    Scenario: A bubble takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 300
            ChatBubble {
                objectName: "b"; width: 500; text: "Hi"; entering: false
                ground: "#0e7c66"; ink: "#ffffee"; muted: "#776655"; author: "Ada"; time: "12:45"
                radius: 4; padding: 20; font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "b-bubble" is "#0e7c66"
      And the property "topLeftRadius" of "b-bubble" is 4
      And the property "bottomRightRadius" of "b-bubble" is 4
      And the property "bottomLeftRadius" of "b-bubble" is 0
      And the property "children.0.color" of "b-bubble" is "#ffffee"
      And the property "children.0.x" of "b-bubble" is 20
      And the property "children.0.font.weight" of "b-bubble" is 700
      And the property "color" of "b-time" is "#776655"
