# Sources: docs/DESIGN.md (Mockups); daisyUI's mockup-browser, mockup-code,
# mockup-phone and mockup-window (https://daisyui.com/components/mockup-code/)
@ljos-only
Feature: Mockups
  A mockup draws a browser, a terminal, a phone or a window around what is
  put in it, to show an app on a page. What it holds is live: it takes
  clicks and the focus. A screen reader reads each as a group by its name,
  and reads code as one text without its prompts. A terminal and a phone's
  case are dark in the dark as in the light. Nothing in them moves, so
  reduced motion leaves them as they are.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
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
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Settings"
    And the "button" named "Save" is inside the "group" named "Settings"
    When the user presses "Tab"
    And the user presses "Space"
    Then the property "log" of "root" is "save;"
    When the user clicks the "button" "Save"
    Then the property "log" of "root" is "save;save;"

  Scenario: A browser is named by its address, which it shows
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "https://example.com"
    And the "label" named "https://example.com" is inside the "group" named "https://example.com"

  Scenario: Code is read as one text, its lit lines in the colour asked for
    When "Main.ljos" is loaded
    Then the property "lit" of "code-line-1" is true
    And the property "lit" of "code-line-0" is false
    And the property "fill" of "code-line-1" is not "#000000"
    When the property "code" of "code" is set to "npm i daisyui"
    Then the "group" named "Install" is described as "npm i daisyui"

  Scenario: A phone's display is in its colour, and what it holds takes clicks
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Phone"
    When the user clicks the "button" "Call"
    Then the property "log" of "root" is "call;"
    And the property "screen" of "phone" is not "#000000"

  Scenario: A named theme restyles them
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "fill" of "window" is "#1d232a"
    And the property "ink" of "code" is "#e4e4e7"

  Scenario: A terminal is dark in the dark as in the light
    Given the file "Night.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Design
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 300; height: 200
          property bool night: true
          property Binding mode: Binding { target: Colors; property: "dark"; value: root.night }
          MockupCode { objectName: "term"; width: 190; code: "ls" }
      }
      """
    When "Night.ljos" is loaded
    Then the property "fill" of "term" is "#1e1e1e"
    And the property "ink" of "term" is "#eaedf0"
    When the property "night" of "root" is set to false
    Then the property "fill" of "term" is "#242729"
    And the property "ink" of "term" is "#f8f9fa"

  Scenario: A phone's case is dark in the dark as in the light
    Given the file "Night.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Design
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 300; height: 600
          property bool night: true
          property Binding mode: Binding { target: Colors; property: "dark"; value: root.night }
          MockupPhone { objectName: "phone"; width: 200; height: 400 }
      }
      """
    When "Night.ljos" is loaded
    Then the property "fill" of "phone" is "#1e1e1e"
    And the property "border.color" of "phone" is "#3d3d3e"
    And the property "fill" of "phone-camera" is "#1e1e1e"
    And the property "fill" of "phone-display" is "#0c0c0c"
    When the property "night" of "root" is set to false
    Then the property "fill" of "phone" is "#242729"
    And the property "fill" of "phone-camera" is "#242729"

  Rule: A using file changes how a mockup looks without an edit to it

    Scenario: A browser and a window take their own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Item {
            width: 600; height: 700
            Column {
                MockupBrowser {
                    objectName: "b"; address: "https://ljos.dev"; width: 480; height: 300
                    ground: "#fff8e6"; ink: "#112233"; line: "#aa5500"; field: "#eeddcc"; dots: "#ff0000"
                    radius: 4; padding: 10; font.weight: Font.Bold
                }
                MockupWindow {
                    objectName: "w"; label: "Settings"; titled: true; width: 480; height: 300
                    ground: "#fff8e6"; ink: "#112233"; line: "#aa5500"; dots: "#ff0000"
                    padding: 10; font.pixelSize: 16
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "b" is "#fff8e6"
      And the property "border.color" of "b" is "#aa5500"
      And the property "fill" of "b-rule" is "#aa5500"
      And the property "radius" of "b" is 4
      And the property "x" of "b-body" is 10
      And the property "fill" of "b-address" is "#eeddcc"
      And the property "children.0.color" of "b-address" is "#112233"
      And the property "children.0.font.weight" of "b-address" is 700
      And the property "fill" of "b-dots-0" is "#ff0000"
      And the property "fill" of "w" is "#fff8e6"
      And the property "fill" of "w-rule" is "#aa5500"
      And the property "x" of "w-body" is 10
      And the property "color" of "w-title" is "#112233"
      And the property "font.pixelSize" of "w-title" is 16
      And the property "fill" of "w-dots-2" is "#ff0000"

    Scenario: A phone takes its own display, case, bezel and corners
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 700
            MockupPhone {
                objectName: "p"
                ground: "#101820"; shell: "#333333"; line: "#ff0000"; bezel: 16; radius: 30
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "p" is "#333333"
      And the property "border.color" of "p" is "#ff0000"
      And the property "radius" of "p" is 30
      And the property "fill" of "p-display" is "#101820"
      And the property "x" of "p-display" is 16
      And the property "radius" of "p-display" is 14

    Scenario: Code takes its own colours, padding and type, and its lines are the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Layout
        import Ljos.Components
        Item {
            width: 600; height: 700
            Column {
                MockupCode {
                    objectName: "code"; code: "npm i\ndone"
                    ground: "#002b36"; ink: "#93a1a1"; dots: "#ff0000"
                    padding: 12; font.pixelSize: 18
                }
                MockupCode {
                    objectName: "own"; code: "one\ntwo"
                    delegate: Component {
                        Rectangle {
                            required property int index
                            required property string modelData
                            objectName: "mine-" + index
                            width: 100; height: 20
                            property string shows: modelData
                        }
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "code" is "#002b36"
      And the property "fill" of "code-line-0" is "#002b36"
      And the property "children.1.color" of "code-line-1" is "#93a1a1"
      And the property "children.1.x" of "code-line-1" is 12
      And the property "children.1.font.pixelSize" of "code-line-1" is 18
      And the property "fill" of "code-dots-0" is "#ff0000"
      And the property "shows" of "mine-1" is "two"
