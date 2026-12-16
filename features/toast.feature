# Sources: shadcn/ui's sonner (https://ui.shadcn.com/docs/components/sonner),
# daisyUI's toast (https://daisyui.com/components/toast/),
# WAI-ARIA's status role (https://www.w3.org/TR/wai-aria-1.2/#status)
@ljos-only
Feature: Toast
  A Toaster stacks short notices in a corner of the window. Each is read
  politely by a screen reader as it comes, goes by itself after its time
  unless the pointer is over the stack or the keyboard is on it, and can
  be closed or acted on. Only so many show at once. With reduced motion
  they fade in where they stand.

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
          property string pick: ""
          property bool high: false
          property string done: ""
          property int bolded: 0
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          function saved() { toaster.show("Saved", "Your note is safe.", "success") }
          function quick() { toaster.show("Sent", "", "base", "", 1000) }
          function undoable() { toaster.show("Moved to the bin", "", "base", "Undo", 0) }
          function failed() { toaster.show("Not sent", "The server did not answer.", "error") }
          function elsewhere() { second.forceActiveFocus() }
          Button { objectName: "first"; text: "First"; focus: true }
          Button { id: second; objectName: "second"; y: 40; text: "Second" }
          Shortcut { sequence: "Ctrl+B"; onActivated: root.bolded = root.bolded + 1 }
          Toaster {
              id: toaster
              objectName: "toaster"
              position: root.high ? "top-center" : "bottom-right"
              onActed: (key, action) => root.done = action
          }
      }
      """

  Scenario: A notice shows in the corner and is read politely as a status
    When "Main.ljos" is loaded
    Given an assistive technology is listening
    When the method "saved" of "root" is called
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 1
    And the accessibility tree has a "status" named "Saved. Your note is safe."
    And the "status" named "Saved. Your note is safe." is live
    And the "status" named "Saved. Your note is safe." is not assertive
    And the property "y" of "shelf" is at least 300
    And the property "x" of "shelf" is 28

  Scenario: An error is read politely too
    When "Main.ljos" is loaded
    Given an assistive technology is listening
    When the method "failed" of "root" is called
    And 300 milliseconds pass
    Then the "status" named "Not sent. The server did not answer." is not assertive

  Scenario: It goes by itself after its time
    When "Main.ljos" is loaded
    And the method "quick" of "root" is called
    And 900 milliseconds pass
    Then the property "count" of "toaster" is 1
    When 500 milliseconds pass
    Then the property "count" of "toaster" is 0

  Scenario: It waits while the pointer is over the stack, then takes its full time again
    When "Main.ljos" is loaded
    And the method "quick" of "root" is called
    And 300 milliseconds pass
    And the user moves the pointer to 200, 360
    And 1500 milliseconds pass
    Then the property "held" of "toaster" is true
    And the property "count" of "toaster" is 1
    When the user moves the pointer to 200, 100
    And 900 milliseconds pass
    Then the property "count" of "toaster" is 1
    When 500 milliseconds pass
    Then the property "count" of "toaster" is 0

  Scenario: Its hotkey takes the keyboard to it, and it waits while the keyboard is there
    When "Main.ljos" is loaded
    And the method "quick" of "root" is called
    And 300 milliseconds pass
    And the user presses "Alt+T"
    Then the property "waiting" of "toast1" is true
    And the accessibility tree's focus is the "button" named "Close"
    And the property "visualFocus" of "toast1-close" is true
    When 1500 milliseconds pass
    Then the property "count" of "toaster" is 1
    When the user presses "Space"
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 0
    And the accessibility tree's focus is the "button" named "First"

  Scenario: The page's own shortcuts still work while a notice shows
    When "Main.ljos" is loaded
    And the method "undoable" of "root" is called
    And 300 milliseconds pass
    And the user presses "Ctrl+B"
    Then the property "bolded" of "root" is 1
    And the property "count" of "toaster" is 1
    And the accessibility tree's focus is the "button" named "First"

  Scenario: A notice that goes while the keyboard is on another leaves it there
    When "Main.ljos" is loaded
    And the method "quick" of "root" is called
    And the method "undoable" of "root" is called
    And 300 milliseconds pass
    And the user presses "Alt+T"
    Then the property "focused" of "toast2" is true
    When 1500 milliseconds pass
    Then the property "count" of "toaster" is 1
    And the property "focused" of "toast2" is true

  Scenario: The keyboard goes back to where it last was, not to where the hotkey found it
    When "Main.ljos" is loaded
    And the method "quick" of "root" is called
    And 300 milliseconds pass
    And the user presses "Alt+T"
    Then the property "focused" of "toast1" is true
    When the method "elsewhere" of "root" is called
    And 1500 milliseconds pass
    Then the property "count" of "toaster" is 0
    And the accessibility tree's focus is the "button" named "Second"
    When the method "undoable" of "root" is called
    And 300 milliseconds pass
    And the user presses "Alt+T"
    And the user presses "Space"
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 0
    And the accessibility tree's focus is the "button" named "Second"

  Scenario: A notice pushed out by newer ones while the keyboard is on it gives the keyboard back
    When "Main.ljos" is loaded
    And the method "saved" of "root" is called
    And 300 milliseconds pass
    And the user presses "Alt+T"
    Then the property "focused" of "toast1" is true
    When the method "failed" of "root" is called
    And the method "undoable" of "root" is called
    And the method "quick" of "root" is called
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 3
    And the accessibility tree's focus is the "button" named "First"

  Scenario: Its close button and its action let it go
    When "Main.ljos" is loaded
    And the method "undoable" of "root" is called
    And 300 milliseconds pass
    And the user clicks the "button" "Undo"
    And 300 milliseconds pass
    Then the property "done" of "root" is "Undo"
    And the property "count" of "toaster" is 0
    When the method "saved" of "root" is called
    And 300 milliseconds pass
    And the user clicks the "button" "Close"
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 0

  Scenario: Only three show at once, the newest nearest the edge
    When "Main.ljos" is loaded
    And the method "saved" of "root" is called
    And the method "failed" of "root" is called
    And the method "undoable" of "root" is called
    And the method "quick" of "root" is called
    And 300 milliseconds pass
    Then the property "count" of "toaster" is 3
    And the property "y" of "toast4" is at least 100
    And the property "y" of "toast2" is 0

  Scenario: At the top it stacks from the top edge
    When "Main.ljos" is loaded
    And the property "high" of "root" is set to true
    And the method "saved" of "root" is called
    And 300 milliseconds pass
    Then the property "y" of "shelf" is 16
    And the property "x" of "shelf" is 22

  Scenario: It rises in, or with reduced motion only fades in
    When "Main.ljos" is loaded
    And the method "saved" of "root" is called
    And 100 milliseconds pass
    Then the property "sliding" of "toast1" is true
    And the property "rise" of "toast1" is not 0
    When 300 milliseconds pass
    Then the property "rise" of "toast1" is 0
    And the property "opacity" of "toast1" is 1
    When the application sets the system setting "reduced motion" to true
    And the method "failed" of "root" is called
    And 100 milliseconds pass
    Then the property "sliding" of "toast2" is false
    And the property "rise" of "toast2" is 0
    And the property "opacity" of "toast2" is not 1

  Scenario: A named theme colours it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And the method "undoable" of "root" is called
    And 300 milliseconds pass
    Then the property "fill" of "toast1" is "#1d232a"

  Rule: A using file changes how a toast looks without an edit to it

    Scenario: A toast takes its own colours, icon, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 300
            Toast {
                objectName: "own"; title: "Saved"; description: "Your note is safe."; duration: 0
                ground: "#0e7c66"; ink: "#ffffff"; faint: "#dddddd"; mark: "#ffcc00"; line: "#123456"
                iconName: "check"; radius: 0; padding: 10; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "own" is "#0e7c66"
      And the property "border.color" of "own" is "#123456"
      And the property "radius" of "own" is 0
      And the property "children.0.x" of "own" is 10
      And the property "children.0.children.0.color" of "own" is "#ffcc00"
      And the property "children.0.children.0.name" of "own" is "check"
      And the property "children.0.children.1.children.0.color" of "own" is "#ffffff"
      And the property "children.0.children.1.children.0.font.pixelSize" of "own" is 18
      And the property "children.0.children.1.children.1.color" of "own" is "#dddddd"

    Scenario: A toast given its own ground and ink reads its description on that ground
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 500; height: 300
            Toast {
                objectName: "own"; title: "Saved"; description: "Your note is safe."; duration: 0
                ground: "#0e7c66"; ink: "#ffffff"
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "faint" of "own" is "#e9f3f1"
      And the property "children.0.children.1.children.1.color" of "own" is "#e9f3f1"

    Scenario: A toaster makes its notices from the using file's own toast
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 500; height: 400
            function saved() { toaster.show("Saved", "Your note is safe.", "success", "", 0) }
            Toaster {
                id: toaster
                objectName: "toaster"
                delegate: Toast {
                    required property int noticeKey
                    required property string noticeTitle
                    objectName: "mine" + noticeKey
                    key: noticeKey
                    title: noticeTitle
                    ground: "#0e7c66"
                    onGone: toaster.drop(key)
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the method "saved" of "root" is called
      And 300 milliseconds pass
      Then the property "count" of "toaster" is 1
      And the property "fill" of "mine1" is "#0e7c66"
      And the property "title" of "mine1" is "Saved"

    Scenario: The hotkey takes the keyboard to a using file's own toast too, which takes the toaster's time
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 500; height: 400
            function saved() { toaster.show("Saved", "Your changes are kept.") }
            Button { objectName: "first"; text: "First"; focus: true }
            Toaster {
                id: toaster
                objectName: "toaster"
                duration: 1000
                hotkey: "F8"
                delegate: Toast {
                    required property int noticeKey
                    required property string noticeTitle
                    required property int noticeDuration
                    objectName: "mine" + noticeKey
                    key: noticeKey
                    title: noticeTitle
                    duration: noticeDuration
                    onGone: toaster.drop(key)
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the method "saved" of "root" is called
      And 300 milliseconds pass
      Then the property "duration" of "mine1" is 1000
      When the user presses "F8"
      Then the accessibility tree's focus is the "button" named "Close"
      When the user presses "Space"
      And 300 milliseconds pass
      Then the property "count" of "toaster" is 0
      And the accessibility tree's focus is the "button" named "First"

    Scenario: A using file's toast that takes the notice's text writes the line under the title
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 500; height: 400
            function saved() { toaster.show("Saved", "Your changes are kept.") }
            Toaster {
                id: toaster
                delegate: Toast {
                    required property int noticeKey
                    required property string noticeTitle
                    required property string noticeText
                    objectName: "mine" + noticeKey
                    key: noticeKey
                    title: noticeTitle
                    description: noticeText
                    onGone: toaster.drop(key)
                }
            }
        }
        """
      When "Main.ljos" is loaded
      And the method "saved" of "root" is called
      And 300 milliseconds pass
      Then the property "description" of "mine1" is "Your changes are kept."
