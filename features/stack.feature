# Sources: docs/DESIGN.md (Stack); daisyUI's stack (https://daisyui.com/components/stack/)
@ljos-only
Feature: Stack
  Things laid one on another: the first on top, two behind it peeking out
  toward the bottom, the top, the start or the end, each narrower. The one on
  top takes the pointer; `front` puts another on top. A screen reader reads a
  group named by its label. Nothing moves and nothing is coloured, so there
  is no reduced motion or theme to change it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads a group with what is stacked in it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Stack {
              width: 300; height: 140
              label: "Notices"
              Button { text: "Newest" }
              Button { text: "Older" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Notices"
    And the "button" named "Newest" is inside the "group" named "Notices"
    And the "button" named "Older" is inside the "group" named "Notices"

  Scenario: The one on top takes the pointer, and front puts another on top
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 300
          property string pressed: ""
          Stack {
              objectName: "s"
              width: 300; height: 140
              Button { text: "A"; onClicked: root.pressed += "A" }
              Button { text: "B"; onClicked: root.pressed += "B" }
              Button { text: "C"; onClicked: root.pressed += "C" }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user presses the pointer at 150, 60
    And the user releases the pointer at 150, 60
    Then the property "pressed" of "root" is "A"
    When the property "front" of "s" is set to 1
    And the user presses the pointer at 150, 60
    And the user releases the pointer at 150, 60
    Then the property "pressed" of "root" is "AB"

  Scenario Outline: The ones behind peek out toward the <placement>, each narrower
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Stack {
              width: 300; height: 140
              LayoutMirroring.enabled: <mirrored>
              placement: "<placement>"
              Item { objectName: "a" }
              Item { objectName: "b" }
              Item { objectName: "c" }
              Item { objectName: "d" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "<at>" of "a" is <first>
    And the property "<at>" of "c" is <third>
    And the property "<size>" of "a" is <whole>
    And the property "<size>" of "c" is <narrower>
    And the property "visible" of "d" is false

    Examples:
      | placement | mirrored | at | first | third | size   | whole | narrower |
      | bottom    | false    | y  | 0     | 16    | width  | 300   | 268      |
      | top       | false    | y  | 16    | 0     | width  | 300   | 268      |
      | end       | false    | x  | 0     | 16    | height | 140   | 108      |
      | start     | false    | x  | 16    | 0     | height | 140   | 108      |
      | start     | true     | x  | 0     | 16    | height | 140   | 108      |
