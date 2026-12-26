# Sources: docs/DESIGN.md (File input); daisyUI's file input
# (https://daisyui.com/components/file-input/), shadcn/ui's input
# (https://ui.shadcn.com/docs/components/input)
@ljos-only
Feature: File input
  A file input holds the files the user chose: its button opens the
  system's file dialog, and the name of the file chosen shows beside it. A
  screen reader reads the button with the file chosen. The name fades in,
  with reduced motion too. A named theme colours the button.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: The button opens the system's dialog and the file chosen shows
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          FileInput { objectName: "f"; label: "Notes"; title: "Open notes" }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Notes" is described as "No file chosen"
    When the user clicks the "button" "Notes"
    Then the system shows an "open file" dialog titled "Open notes"
    When the user chooses "/home/user/my notes.txt" in the system dialog
    Then the property "fileName" of "f" is "my notes.txt"
    And the property "file" of "f" is "file:///home/user/my notes.txt"
    And the "button" named "Notes" is described as "my notes.txt"

  Scenario Outline: Its button is named by the name set on it, its label, or what it says
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          FileInput { <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "<name>" is described as "No file chosen"
    And the accessibility tree has no "group" named "<name>"

    Examples:
      | given                                      | name        |
      | Accessible.name: "Resume"                  | Resume      |
      | Accessible.name: "Resume"; label: "File"   | Resume      |
      | label: "File"                              | File        |
      | action: "Pick a file"                      | Pick a file |

  Scenario: Several files are counted
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          FileInput { objectName: "f"; label: "Photos"; multiple: true }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Photos"
    And the user chooses the files "/a.png, /b.png" in the system dialog
    Then the property "fileName" of "f" is "2 files"
    And the property "files" of "f" is ["file:///a.png", "file:///b.png"]

  Scenario: Dismissing the dialog keeps what was there
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          FileInput { objectName: "f"; label: "Notes" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Notes"
    And the user dismisses the system dialog
    Then the property "fileName" of "f" is ""
    And the "button" named "Notes" is described as "No file chosen"

  Scenario: With reduced motion the name still fades in
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 200
          FileInput { objectName: "f"; label: "Notes" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Notes"
    And the user chooses "/home/user/notes.txt" in the system dialog
    And 40 milliseconds pass
    Then the property "shownName" of "f" is at least 0.05
    And the property "shownName" of "f" is at most 0.95
    When 400 milliseconds pass
    Then the property "shownName" of "f" is 1

  Scenario: A named theme colours the button
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          FileInput { objectName: "f"; label: "Notes"; color: "primary" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "shown" of "f-button" is "#605dff"

  Rule: A using file changes how a file input looks without an edit to it

    Scenario: A file input takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            FileInput {
                objectName: "f"; label: "Avatar"
                ground: "#f6f6f0"; line: "#336699"; muted: "#665544"
                radius: 0; padding: 22; font.italic: true
                button.radius: 0
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.children.1.fill" of "f" is "#f6f6f0"
      And the property "children.0.children.1.border.color" of "f" is "#336699"
      And the property "children.0.children.1.radius" of "f" is 0
      And the property "children.0.children.1.children.1.anchors.leftMargin" of "f" is 22
      And the property "children.0.children.1.children.1.color" of "f" is "#665544"
      And the property "children.0.children.1.children.1.font.italic" of "f" is true
      And the property "background.topLeftRadius" of "f-button" is 0
