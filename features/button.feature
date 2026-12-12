# Sources: docs/DESIGN.md (Button); daisyUI's button (https://daisyui.com/components/button/),
# shadcn/ui's button (https://ui.shadcn.com/docs/components/button)
@ljos-only
Feature: Button
  A button in one of the look's colours and variants presses on a click,
  on Space and on a screen reader's request, and does nothing while busy.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A click presses the button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          property int presses: 0
          objectName: "root"
          Button { objectName: "save"; text: "Save"; color: "primary"; onClicked: parent.presses++ }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Save"
    Then the property "presses" of "root" is 1

  Scenario: A busy button ignores clicks and says it is busy
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          property int presses: 0
          objectName: "root"
          Button { objectName: "save"; text: "Save"; loading: true; onClicked: parent.presses++ }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Save"
    Then the property "presses" of "root" is 0
    And the property "enabled" of "save" is false
    And the property "Accessible.description" of "save" is "Busy"

  Scenario: A screen reader presses the button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          property int presses: 0
          objectName: "root"
          Button { text: "Send"; variant: "outline"; onClicked: parent.presses++ }
      }
      """
    When "Main.ljos" is loaded
    And an assistive technology asks the "button" named "Send" to press
    Then the property "presses" of "root" is 1

  Scenario: A dash button draws its line in dashes, an outline button in one line
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Layout
      import Ljos.Components
      Row {
          objectName: "root"
          width: 300; height: 200
          Button { objectName: "dash"; text: "Draft"; color: "primary"; variant: "dash" }
          Button { objectName: "outline"; text: "Plain"; color: "primary"; variant: "outline" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "background.border.dash" of "dash" is [3, 3]
    And the property "background.border.width" of "dash" is 1
    And the property "background.border.dash" of "outline" is []
    And the property "background.border.width" of "outline" is 1

  Scenario: Space presses the focused button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          property int presses: 0
          objectName: "root"
          Button { text: "Go"; focus: true; onClicked: parent.presses++ }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    Then the property "presses" of "root" is 1

  Scenario: Each size has its own height, and md and up meet a touch target
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Button { objectName: "xs"; text: "A"; size: "xs" }
          Button { objectName: "md"; text: "A"; y: 50 }
          Button { objectName: "xl"; text: "A"; size: "xl"; y: 120 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "xs" is 24
    And the property "height" of "md" is 40
    And the property "height" of "xl" is 56

  Scenario: A named theme restyles the button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Button { objectName: "save"; text: "Save"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ground" of "save" is "#605dff"

  Rule: A using file changes how a button looks without an edit to it

    Scenario: A button takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Button {
                objectName: "book"; text: "Book"
                ground: "#0e7c66"; ink: "#ffffff"; radius: 999
                padding: 20; font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "book" is "#0e7c66"
      And the property "contentItem.children.0.children.2.color" of "book" is "#ffffff"
      And the property "background.topLeftRadius" of "book" is 999
      And the property "leftPadding" of "book" is 20
      And the property "font.weight" of "book" is 700
      And the property "contentItem.children.0.children.2.font.weight" of "book" is 700

    Scenario: A button's plate is replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Button {
                objectName: "own"; text: "Own"
                background: Rectangle { objectName: "plate"; fill: "#123456" }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "own" is "#123456"
