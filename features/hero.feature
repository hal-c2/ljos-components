# Sources: docs/DESIGN.md (Footer / Hero); daisyUI's hero
# (https://daisyui.com/components/hero/)
@ljos-only
Feature: Hero
  A hero is the large block at the top of a page: a title read as a
  heading, a line under it and what to do next, with a picture beside the
  text where it fits and over it in a narrow window, or behind it under a
  shade. A picture fades in once it has loaded; nothing moves, so reduced
  motion keeps that.

  Scenario: Its title is a heading in a group, and its action runs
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
          Hero {
              objectName: "hero"
              width: 400
              title: "Hello there"
              description: "A line about it."
              actions: [Button { text: "Get started"; color: "primary"; onClicked: root.log += "go;" }]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Hello there"
    And the "heading" named "Hello there" is inside the "group" named "Hello there"
    And the property "centered" of "hero" is true
    When the user clicks the "button" "Get started"
    Then the property "log" of "root" is "go;"
    When the user presses "Tab"
    And the user presses "Space"
    Then the property "log" of "root" is "go;go;"

  Scenario: A picture stands beside the text where it fits, and over it where it does not
    Given the files of the directory "../Ljos"
    And a 40 by 40 image file "red.png" filled with "#ff0000"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property real across: 400
          Hero {
              objectName: "hero"
              width: root.across
              breakpoint: 600
              title: "Team"
              figure: url("red.png")
              figureAlt: "A red square"
          }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "showsFigure" of "hero" is true
    And the accessibility tree has a "image" named "A red square"
    And the property "horizontal" of "hero" is false
    And the property "centered" of "hero" is true
    When the property "across" of "root" is set to 800
    Then the property "horizontal" of "hero" is true
    And the property "centered" of "hero" is false

  Scenario: With reduced motion a picture still fades in
    Given the system setting "reduced motion" is true
    And the files of the directory "../Ljos"
    And a 40 by 40 image file "red.png" filled with "#ff0000"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          Hero { objectName: "hero"; width: 400; title: "Team"; figure: url("red.png") }
      }
      """
    When "Main.ljos" is loaded
    And 60 milliseconds pass
    Then the property "showsFigure" of "hero" is true
    And the property "figureOpacity" of "hero" is at most 0.95
    When 500 milliseconds pass
    Then the property "figureOpacity" of "hero" is 1

  Scenario: A backdrop is shaded, its text in the shade's ink, and a named theme restyles it
    Given the files of the directory "../Ljos"
    And a 40 by 40 image file "red.png" filled with "#ff0000"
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
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Hero { objectName: "plain"; width: 400; height: 100; title: "Plain" }
          Hero { objectName: "shaded"; y: 120; width: 400; height: 100; title: "Shaded"; backdrop: url("red.png") }
      }
      """
    When "Main.ljos" is loaded
    And 400 milliseconds pass
    Then the property "showsBackdrop" of "shaded" is true
    And the property "ink" of "shaded" is not "#000000"
    When the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "fill" of "plain" is "#191e24"

  Rule: A using file changes how a hero looks without an edit to it

    Scenario: A hero takes its own colours, measures and type
      Given the files of the directory "../Ljos"
      And the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 960; height: 600
            Hero {
                objectName: "h"; width: 960
                title: "Hello there"; description: "A line."
                ground: "#101820"; ink: "#f2aa4c"; shade: "#ff0000"; padding: 8; spacing: 12; figureRadius: 0
                font.pixelSize: 64; font.italic: true
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "fill" of "h" is "#101820"
      And the property "children.1.fill" of "h" is "#ff0000"
      And the property "children.2.width" of "h" is 560
      And the property "children.2.spacing" of "h" is 12
      And the property "children.2.children.0.children.2.radius" of "h" is 0
      And the property "children.2.children.1.children.0.color" of "h" is "#f2aa4c"
      And the property "children.2.children.1.children.0.font.pixelSize" of "h" is 64
      And the property "children.2.children.1.children.0.font.italic" of "h" is true
      And the property "implicitHeight" of "h" is 360
