# Sources: docs/DESIGN.md (FAB); daisyUI's FAB
# (https://daisyui.com/components/fab/)
@ljos-only
Feature: FAB
  A floating action button is one round button that opens actions above
  it, each a round button with its name beside it. A click on one runs it
  and closes them; Escape or the button again closes them. A screen reader
  reads a button, and the actions as buttons. The actions rise a little and
  fade in; with reduced motion they only fade in. A named theme colours it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A click opens the actions and a click on one runs it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "button" named "Create"
    And the accessibility tree has no "button" named "Photo"
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is true
    And the accessibility tree has a "button" named "Photo"
    And the accessibility tree has a "button" named "Folder"
    When the user clicks the "button" "Note"
    Then the property "log" of "root" is "1;"
    And the property "opened" of "f" is false

  Scenario: A name set on it is what its button and its actions are called
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          Fab { x: 320; y: 220; text: "Create"; Accessible.name: "Add to the album"; model: ["Photo"] }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "button" named "Add to the album"
    And the accessibility tree has no "group" named "Add to the album"
    When the user clicks the "button" "Add to the album"
    Then the accessibility tree has a "dialog" named "Add to the album"

  Scenario: Escape closes them, and so does the button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Create"
    And the user presses "Escape"
    Then the property "opened" of "f" is false
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is true
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is false
    And the property "log" of "root" is ""

  Scenario: The keyboard opens them and a screen reader runs one
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Space"
    Then the property "opened" of "f" is true
    When an assistive technology asks the "button" named "Folder" to press
    Then the property "log" of "root" is "2;"

  Scenario: The actions rise and fade in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Create"
    And 40 milliseconds pass
    Then the property "rising" of "f" is true
    And the property "lift" of "f-2" is at least 1
    And the property "shown" of "f-2" is at least 0.05
    And the property "shown" of "f-2" is at most 0.95
    When 500 milliseconds pass
    Then the property "lift" of "f-0" is 0
    And the property "shown" of "f-0" is 1

  Scenario: With reduced motion they only fade in
    Given the system setting "reduced motion" is true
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
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Create"
    And 40 milliseconds pass
    Then the property "rising" of "f" is false
    And the property "lift" of "f-2" is 0
    And the property "shown" of "f-2" is at least 0.05
    And the property "shown" of "f-2" is at most 0.95
    When 500 milliseconds pass
    Then the property "shown" of "f-0" is 1

  Scenario: A named theme colours it
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string log: ""
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Fab {
              objectName: "f"
              x: 320; y: 320
              text: "Create"
              model: ["Photo", "Note", "Folder"]
              icons: ["image", "pencil", "folder"]
              onActivated: (i: int) => root.log += i + ";"
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ground" of "f-button" is "#605dff"

  Rule: A using file changes how a floating action button looks without an edit to it

    Scenario: A floating action button takes its own colours, its names' plates and their type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            Fab {
                objectName: "f"; x: 300; y: 300; text: "Add"; model: ["Song"]
                ground: "#0e7c66"; ink: "#fafafa"
                labelGround: "#222222"; labelInk: "#eeeeee"; labelLine: "#444444"; labelRadius: 999
                font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      And the user clicks the "button" "Add"
      And 300 milliseconds pass
      Then the property "ground" of "f-button" is "#0e7c66"
      And the property "ink" of "f-button" is "#fafafa"
      And the property "children.0.children.0.fill" of "f-0" is "#222222"
      And the property "children.0.children.0.border.color" of "f-0" is "#444444"
      And the property "children.0.children.0.radius" of "f-0" is 999
      And the property "children.0.children.0.children.0.color" of "f-0" is "#eeeeee"
      And the property "children.0.children.0.children.0.font.weight" of "f-0" is 700

    Scenario: A floating action button's actions are replaced by the app's own, and still run
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 400; height: 400
            property string log: ""
            Fab {
                id: fab
                objectName: "f"; x: 300; y: 300; text: "Add"; model: ["Song", "Album"]
                onActivated: (i: int) => root.log += i + ";"
                delegate: Component {
                    Button {
                        required property string modelData
                        required property int index
                        text: "Play " + modelData
                        onClicked: fab.trigger(index)
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the user clicks the "button" "Add"
      And the user clicks the "button" "Play Album"
      Then the property "log" of "root" is "1;"
      And the property "opened" of "f" is false
