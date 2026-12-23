# Sources: docs/DESIGN.md (Dock); daisyUI's dock
# (https://daisyui.com/components/dock/)
@ljos-only
Feature: Dock
  A dock is a bar along the bottom of an app: places with an icon over a
  label that share its width, one of them current and marked by a line
  under its icon. A screen reader reads a tab list of tabs; a click or the
  keyboard chooses a place; the line grows in, and with reduced motion
  fades in where it is.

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
          property int page: -1
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Dock {
              id: dock
              objectName: "dock"
              label: "Main"
              focus: true
              y: 336
              width: 400
              model: ["Home", "Inbox", "Settings"]
              icons: ["house", "inbox", "settings"]
              onActivated: index => root.page = index
          }
      }
      """

  Scenario: It is a tab list of places sharing its width
    When "Main.ljos" is loaded
    Then the accessibility tree has a "tablist" named "Main"
    And the "tab" named "Inbox" is inside the "tablist" named "Main"
    And the "tab" named "Home" is selected
    And the property "height" of "dock" is 64
    And the property "width" of "dock-1" is at least 133
    And the property "width" of "dock-1" is at most 134

  Scenario: A click chooses a place and marks it
    When "Main.ljos" is loaded
    And the user clicks the "tab" "Settings"
    And 300 milliseconds pass
    Then the property "currentIndex" of "dock" is 2
    And the property "page" of "root" is 2
    And the "tab" named "Settings" is selected
    And the "tab" named "Home" is not selected
    And the property "markWidth" of "dock-2" is 24
    And the property "markOpacity" of "dock-0" is 0

  Scenario: The arrow keys go along the places
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Right"
    And the user presses "Space"
    Then the property "currentIndex" of "dock" is 1

  Scenario: The line grows in under the place chosen
    When "Main.ljos" is loaded
    And the user clicks the "tab" "Inbox"
    And 40 milliseconds pass
    Then the property "markWidth" of "dock-1" is at most 23
    And the property "markWidth" of "dock-1" is at least 1

  Scenario: With reduced motion the line fades in at its own width
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "tab" "Inbox"
    And 40 milliseconds pass
    Then the property "growing" of "dock" is false
    And the property "markWidth" of "dock-1" is 24
    And the property "markOpacity" of "dock-1" is at most 0.99
    And the property "markOpacity" of "dock-1" is at least 0.01
    When 300 milliseconds pass
    Then the property "markOpacity" of "dock-1" is 1

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "ink" of "dock-0" is "#ecf9ff"

  Rule: A using file changes how a dock looks without an edit to it

    Scenario: A dock takes its own colours and type
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 400; height: 400
            Dock {
                objectName: "d"; y: 336; width: 400
                model: ["Home", "Inbox"]
                icons: ["house", "inbox"]
                ground: "#1f2430"; line: "#ff0000"; ink: "#f2aa4c"; mark: "#00ff00"; muted: "#8090a0"
                font.italic: true
            }
        }
        """
      When "Own.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "d" is "#1f2430"
      And the property "background.children.0.fill" of "d" is "#ff0000"
      And the property "shown" of "d-0" is "#f2aa4c"
      And the property "shown" of "d-1" is "#8090a0"
      And the property "line" of "d-0" is "#00ff00"
      And the property "font.italic" of "d-1" is true

    Scenario: A dock draws its places as told
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            Dock {
                objectName: "e"; y: 260; width: 400
                model: ["Home", "Inbox"]
                delegate: Component {
                    DockItem {
                        required property string modelData
                        required property int index
                        objectName: `e-${index}`
                        text: modelData + " Page"
                        width: 200; height: 64
                    }
                }
            }
        }
        """
      When "Own.ljos" is loaded
      And 300 milliseconds pass
      Then the property "text" of "e-1" is "Inbox Page"
