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
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    Then the accessibility tree has a "button" named "Create"
    And the accessibility tree has no "button" named "Photo"
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is true
    And the accessibility tree has a "button" named "Photo"
    And the accessibility tree has a "button" named "Folder"
    When the user clicks the "button" "Note"
    Then the property "log" of "root" is "1;"
    And the property "opened" of "f" is false

  Scenario: Escape closes them, and so does the button
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user clicks the "button" "Create"
    And the user presses "Escape"
    Then the property "opened" of "f" is false
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is true
    When the user clicks the "button" "Create"
    Then the property "opened" of "f" is false
    And the property "log" of "root" is ""

  Scenario: The keyboard opens them and a screen reader runs one
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user presses "Tab"
    And the user presses "Space"
    Then the property "opened" of "f" is true
    When an assistive technology asks the "button" named "Folder" to press
    Then the property "log" of "root" is "2;"

  Scenario: The actions rise and fade in
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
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
    And the file "Main.qml":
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
    When "Main.qml" is loaded
    And the user clicks the "button" "Create"
    And 40 milliseconds pass
    Then the property "rising" of "f" is false
    And the property "lift" of "f-2" is 0
    And the property "shown" of "f-2" is at least 0.05
    And the property "shown" of "f-2" is at most 0.95
    When 500 milliseconds pass
    Then the property "shown" of "f-0" is 1

  Scenario: A named theme colours it
    Given the file "Main.qml":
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
    When "Main.qml" is loaded
    Then the property "ground" of "f-button" is "#605dff"
