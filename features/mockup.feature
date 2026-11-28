# Sources: docs/DESIGN.md (Mockups); daisyUI's mockup-browser, mockup-code,
# mockup-phone and mockup-window (https://daisyui.com/components/mockup-code/)
@ljos-only
Feature: Mockups
  A mockup draws a browser, a terminal, a phone or a window around what is
  put in it, to show an app on a page. What it holds is live: it takes
  clicks and the focus. A screen reader reads each as a group by its name,
  and reads code as one text without its prompts. Nothing in them moves,
  so reduced motion leaves them as they are.

  Background:
    Given the files of the directory "../components"
    And the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import "components"

      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          MockupWindow {
              objectName: "window"
              width: 190; height: 120
              label: "Settings"
              Button { x: 8; y: 8; text: "Save"; onClicked: root.log += "save;" }
          }
          MockupBrowser {
              objectName: "browser"
              x: 200; width: 190; height: 120
              address: "https://example.com"
          }
          MockupCode {
              objectName: "code"
              y: 140; width: 190
              label: "Install"
              prefix: "$"
              code: "npm i daisyui\nDone!"
              highlights: [1]
              highlightColor: "success"
          }
          MockupPhone {
              objectName: "phone"
              x: 200; y: 140; width: 150; height: 250
              label: "Phone"
              color: "primary"
              Button { text: "Call"; onClicked: root.log += "call;" }
          }
      }
      """

  Scenario: What a window holds takes clicks and the focus
    When "Main.qml" is loaded
    Then the accessibility tree has a "group" named "Settings"
    And the "button" named "Save" is inside the "group" named "Settings"
    When the user presses "Tab"
    And the user presses "Space"
    Then the property "log" of "root" is "save;"
    When the user clicks the "button" "Save"
    Then the property "log" of "root" is "save;save;"

  Scenario: A browser is named by its address, which it shows
    When "Main.qml" is loaded
    Then the accessibility tree has a "group" named "https://example.com"
    And the "label" named "https://example.com" is inside the "group" named "https://example.com"

  Scenario: Code is read as one text, its lit lines in the colour asked for
    When "Main.qml" is loaded
    Then the property "lit" of "code-line-1" is true
    And the property "lit" of "code-line-0" is false
    And the property "fill" of "code-line-1" is not "#000000"
    When the property "code" of "code" is set to "npm i daisyui"
    Then the "group" named "Install" is described as "npm i daisyui"

  Scenario: A phone's display is in its colour, and what it holds takes clicks
    When "Main.qml" is loaded
    Then the accessibility tree has a "group" named "Phone"
    When the user clicks the "button" "Call"
    Then the property "log" of "root" is "call;"
    And the property "screen" of "phone" is not "#000000"

  Scenario: A named theme restyles them
    When "Main.qml" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "fill" of "window" is "#1d232a"
    And the property "ink" of "code" is "#e4e4e7"
