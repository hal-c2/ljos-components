# Sources: docs/DESIGN.md (Input group, OTP input); shadcn/ui's input group
# (https://ui.shadcn.com/docs/components/input-group) and input OTP
# (https://ui.shadcn.com/docs/components/input-otp); daisyUI's input
# (https://daisyui.com/components/input/)
@ljos-only
Feature: Input group and OTP input
  An input group is a text field with things fixed at its ends inside one
  frame: a glyph, a word, buttons. A screen reader reads the field by its
  label, with the words at its ends. An OTP input is one field shown as a
  row of boxes: it takes only digits, up to its length, and says when the
  code is whole. A character pops into its box; with reduced motion it
  only fades in. A named theme colours the frame and the boxes.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the field with the words at its ends
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          InputGroup { label: "Weight"; prefix: "≈"; suffix: "kg"; hint: "To the nearest kilo" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "textinput" named "Weight"
    And the "textinput" named "Weight" is described as "Starts with ≈. Ends with kg. To the nearest kilo"

  Scenario Outline: <type> without a label is named by what is set on it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          <type> { <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "textinput" named "<name>"
    And the accessibility tree has no "group" named "<name>"
    And the design audit does not report "a11y-unnamed-interactive"

    Examples:
      | type       | given                                             | name        |
      | InputGroup | startIcon: "search"; Accessible.name: "Search"    | Search      |
      | InputGroup | startIcon: "search"; placeholder: "Find a file"   | Find a file |
      | InputGroup | label: "Weight"; Accessible.name: "Net weight"    | Net weight  |
      | OtpInput   | Accessible.name: "Code"                           | Code        |
      | OtpInput   | label: "Code"; Accessible.name: "Code from email" | Code from email |

  Scenario Outline: <type> with no name of any kind is still an error
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 200
          <type> { }
      }
      """
    When "Main.ljos" is loaded
    Then the design audit reports "a11y-unnamed-interactive"

    Examples:
      | type       |
      | InputGroup |
      | OtpInput   |

  Scenario: Typing goes into the field and a button at its end acts on it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 200
          property string copied: ""
          InputGroup {
              id: link
              objectName: "g"
              label: "Link"
              startIcon: "link"
              Button { text: "Copy"; iconName: "copy"; square: true; variant: "ghost"; size: "sm"; onClicked: root.copied = link.text }
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Link"
    And the user types "ljos.dev"
    And the user clicks the "button" "Copy"
    Then the property "copied" of "root" is "ljos.dev"

  Scenario: The frame's edge fades to the focus colour, with reduced motion too
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          InputGroup { objectName: "g"; label: "Search"; startIcon: "search"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Search"
    And 400 milliseconds pass
    Then the property "edge" of "g" is "#605dff"

  Scenario: An OTP input takes only digits, up to its length, and says when it is whole
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 500; height: 200
          property string code: ""
          OtpInput { objectName: "o"; label: "Code"; length: 4; onCompleted: (c: string) => root.code = c }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "textinput" named "Code"
    And the "textinput" named "Code" is described as "4 characters"
    When the user clicks the "textinput" "Code"
    And the user types "1a2b345"
    Then the property "text" of "o" is "1234"
    And the property "code" of "root" is "1234"
    When the user presses "Backspace"
    Then the property "text" of "o" is "123"
    And the property "next" of "o-3" is true

  Scenario: A character pops into its box
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          OtpInput { objectName: "o"; label: "Code"; length: 4 }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Code"
    And the user types "7"
    And 40 milliseconds pass
    Then the property "pop" of "o-0" is at least 0.55
    And the property "pop" of "o-0" is at most 0.95
    When 400 milliseconds pass
    Then the property "pop" of "o-0" is 1
    And the property "shown" of "o-0" is 1

  Scenario: With reduced motion a character only fades in
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          OtpInput { objectName: "o"; label: "Code"; length: 4 }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Code"
    And the user types "7"
    And 40 milliseconds pass
    Then the property "pop" of "o-0" is 1
    And the property "shown" of "o-0" is at least 0.05
    And the property "shown" of "o-0" is at most 0.95
    When 400 milliseconds pass
    Then the property "shown" of "o-0" is 1

  Scenario: A named theme colours the box the next character goes into
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          OtpInput { objectName: "o"; label: "Code"; length: 4; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "textinput" "Code"
    And 400 milliseconds pass
    Then the property "next" of "o-0" is true
    And the property "border.color" of "o-0" is "#605dff"

  Rule: A using file changes how an input group or an OTP input looks without an edit to it

    Scenario: An input group takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            InputGroup {
                objectName: "g"; label: "Price"; prefix: "$"; text: "12"
                ground: "#fff8e6"; ink: "#112233"; line: "#aa5500"; muted: "#776655"
                radius: 999; padding: 18; font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "children.0.children.1.fill" of "g" is "#fff8e6"
      And the property "children.0.children.1.border.color" of "g" is "#aa5500"
      And the property "children.0.children.1.radius" of "g" is 999
      And the property "children.0.children.1.children.0.anchors.leftMargin" of "g" is 18
      And the property "children.0.children.1.children.0.children.1.color" of "g" is "#776655"
      And the property "children.0.children.1.children.0.children.1.font.weight" of "g" is 700
      And the property "field.color" of "g" is "#112233"
      And the property "field.font.weight" of "g" is 700

    Scenario: An OTP input takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 200
            OtpInput {
                objectName: "o"; label: "Code"; length: 4; text: "12"
                ground: "#f4f0ff"; ink: "#220044"; line: "#8844cc"
                radius: 999; font.weight: Font.Black
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "fill" of "o-0" is "#f4f0ff"
      And the property "border.color" of "o-3" is "#8844cc"
      And the property "radius" of "o-0" is 999
      And the property "children.0.color" of "o-0" is "#220044"
      And the property "children.0.font.weight" of "o-0" is 900

    Scenario: An OTP input's boxes are replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 500; height: 200
            OtpInput {
                id: code
                objectName: "o"; label: "Code"; length: 4; groups: [2, 2]; text: "123"
                delegate: Component {
                    Rectangle {
                        required property int modelData
                        objectName: "mine-" + modelData
                        width: 30; height: 30
                        fill: "#123456"
                        property string shows: code.text.charAt(modelData)
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "mine-3" is "#123456"
      And the property "shows" of "mine-2" is "3"
