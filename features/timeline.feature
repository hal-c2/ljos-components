# Sources: docs/DESIGN.md (Timeline); daisyUI's timeline (https://daisyui.com/components/timeline/)
@ljos-only
Feature: Timeline
  A timeline lists things in the order they happened: a screen reader reads
  a list, each event an item named by its title and described by when it
  was, and whether it is done. On one side of the line, or by turns on both
  sides of a line in the middle, following the reading direction. A named
  theme colours the done ones. It does not move, so reduced motion leaves it
  as it is.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A screen reader reads the events in order, and when each was
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 500; height: 400
          Timeline {
              width: 500; label: "Releases"
              events: [{ when: "1984", title: "First Macintosh", text: "A mouse and windows", done: true },
                       { when: "1998", title: "iMac" }]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "list" named "Releases"
    And the "listitem" named "First Macintosh" is inside the "list" named "Releases"
    And the "listitem" named "First Macintosh" is described as "1984, done"
    And the "listitem" named "iMac" is described as "1998"
    And the "label" named "A mouse and windows" is inside the "listitem" named "First Macintosh"
    And the "listitem" named "iMac" is item 2 of 2

  Scenario: Events alternate sides of a line in the middle, and mirror
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 900; height: 400
          Timeline {
              objectName: "t"; width: 600; alternate: true
              events: [{ when: "1", title: "One" }, { when: "2", title: "Two" }]
          }
          Timeline {
              objectName: "m"; y: 200; width: 600; alternate: true
              LayoutMirroring.enabled: true
              events: [{ when: "1", title: "One" }]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "spine" of "t" is 300
    And the property "atStart" of "t-0" is false
    And the property "atStart" of "t-1" is true
    And the property "mirrored" of "m" is true

  Scenario: A named theme colours the done events
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 500; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Timeline { objectName: "t"; width: 500; color: "success"; events: [{ when: "now", title: "Done", done: true }] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "t" is "#00d390"

  Rule: A using file changes how a timeline looks without an edit to it

    Scenario: A timeline takes its own colours, marker, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 400
            Timeline {
                objectName: "t"; width: 500; boxed: true
                events: [{ when: "1984", title: "First", done: true }, { when: "1998", title: "Next" }]
                ground: "#0e7c66"; ink: "#ffffee"; line: "#aa5500"; track: "#dddddd"
                dot: 32; radius: 2; font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "t-0-marker" is "#0e7c66"
      And the property "border.color" of "t-0-marker" is "#aa5500"
      And the property "width" of "t-0-marker" is 32
      And the property "children.0.color" of "t-0-marker" is "#ffffee"
      And the property "border.color" of "t-1-marker" is "#dddddd"
      And the property "radius" of "t-0-box" is 2
      And the property "font.pixelSize" of "t-0-title" is 20

    Scenario: An event is replaced by the app's own
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        Item {
            width: 600; height: 400
            Timeline {
                id: line
                objectName: "t"; width: 500
                events: [{ when: "1984", title: "First" }, { when: "1998", title: "Next" }]
                delegate: Component {
                    Rectangle {
                        required property int index
                        objectName: "mine-" + index
                        width: 100; height: 40
                        property string says: line.events[index].title
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "says" of "mine-1" is "Next"
