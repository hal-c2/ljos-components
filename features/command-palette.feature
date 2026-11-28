# Sources: docs/DESIGN.md (Command palette), docs/design/motion.md;
# shadcn/ui's command (https://ui.shadcn.com/docs/components/command)
@ljos-only
Feature: Command palette
  A command palette is a dialog with a search field over a list of
  commands under their groups' headings. What is typed filters the list,
  best matches first; Up and Down move through the commands, Return runs
  one and closes the dialog, Escape closes it. A screen reader hears a
  dialog named for the palette, a text field and a list whose current
  command is selected. With reduced motion the palette fades in and does
  not grow.

  Background:
    Given the files of the directory "../components"
    And the file "Main.qml":
      """
      import Ljos.Ui
      import "components"

      Item {
          id: root
          objectName: "root"
          width: 600; height: 500
          property string ran: ""
          CommandPalette {
              id: cp
              objectName: "palette"
              commands: [{ id: "new", title: "New file", group: "File", shortcut: "Ctrl+N" },
                         { id: "open", title: "Open file", group: "File" },
                         { id: "theme", title: "Change theme", group: "View", keywords: ["dark"] },
                         { id: "zoom", title: "Zoom in", group: "View" }]
              onTriggered: (id: string) => root.ran = id
          }
      }
      """

  Scenario: The palette reads as a dialog with a field and a list of commands
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    Then the accessibility tree has a "dialog" named "Command palette"
    And the accessibility tree has a "textinput" named "Type a command or search…"
    And the accessibility tree has a "list" named "Command palette"
    And the accessibility tree has a "listboxoption" named "New file"
    And the accessibility tree has a "label" named "View"
    And the "listboxoption" named "New file" is selected
    And the "listboxoption" named "Open file" is not selected

  Scenario: Typing filters the list, best match first
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user types "zo"
    Then the accessibility tree has a "listboxoption" named "Zoom in"
    And the accessibility tree has no "listboxoption" named "New file"
    And the accessibility tree has no "label" named "File"
    And the "listboxoption" named "Zoom in" is selected

  Scenario: A keyword finds a command its title does not name
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user types "dark"
    Then the accessibility tree has a "listboxoption" named "Change theme"
    And the accessibility tree has no "listboxoption" named "Zoom in"

  Scenario: Down moves to the next command, across a heading, and Return runs it
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user presses "Down"
    And the user presses "Down"
    Then the "listboxoption" named "Change theme" is selected
    When the user presses "Return"
    And 300 milliseconds pass
    Then the property "ran" of "root" is "theme"
    And the property "visible" of "palette" is false

  Scenario: Up from the first command wraps to the last
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user presses "Up"
    Then the "listboxoption" named "Zoom in" is selected

  Scenario: A click on a command runs it
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user clicks the "listboxoption" "Open file"
    Then the property "ran" of "root" is "open"

  Scenario: Escape closes the palette without running anything
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user presses "Escape"
    And 300 milliseconds pass
    Then the property "visible" of "palette" is false
    And the property "ran" of "root" is ""

  Scenario: Nothing matching says so
    When "Main.qml" is loaded
    And the window is 600 by 500 pixels
    And the method "open" of "palette" is called
    And 300 milliseconds pass
    And the user types "qqq"
    Then the accessibility tree has a "label" named "No results."

  Scenario: The palette grows in a little as it fades in
    When "Main.qml" is loaded
    And the method "open" of "palette" is called
    And 30 milliseconds pass
    Then the property "scale" of "palette" is at most 0.995
    And the property "opacity" of "palette" is at most 0.99
    When 300 milliseconds pass
    Then the property "scale" of "palette" is 1
    And the property "opacity" of "palette" is 1

  Scenario: With reduced motion the palette only fades in
    When the application sets the system setting "reduced motion" to true
    And "Main.qml" is loaded
    And the method "open" of "palette" is called
    And 30 milliseconds pass
    Then the property "scale" of "palette" is 1
    And the property "opacity" of "palette" is at most 0.99

  Scenario: A named theme restyles the palette
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import "components"

      Item {
          width: 600; height: 500
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          CommandPalette {
              objectName: "palette"
              commands: [{ id: "a", title: "A" }]
          }
      }
      """
    When "Main.qml" is loaded
    And the method "open" of "palette" is called
    Then the property "background.fill" of "palette" is "#1d232a"
