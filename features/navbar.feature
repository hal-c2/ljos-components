# Sources: docs/DESIGN.md (Menu / Navbar …); daisyUI's navbar (https://daisyui.com/components/navbar/),
# shadcn/ui's blocks of site headers (https://ui.shadcn.com/blocks)
@ljos-only
Feature: Navbar
  A bar across the top of a page holds a title, links and actions; a
  screen reader meets a tool bar named by its title with the buttons in
  it, the keyboard goes along it from the start to the end, and where the
  centre has no room it gives way. It has nothing that moves.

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
          property real span: 400
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Navbar {
              objectName: "bar"
              width: root.span
              title: "Acme"
              start: [Button { text: "Menu"; iconName: "menu"; square: true; variant: "ghost"; focus: true }]
              center: [Button { text: "Docs"; variant: "ghost"; onClicked: root.log += "docs;" }]
              end: [Button { text: "Sign in"; color: "primary"; onClicked: root.log += "sign in;" }]
          }
          Navbar { objectName: "coloured"; y: 100; width: 400; color: "primary"; title: "Orders" }
      }
      """

  Scenario: A screen reader meets a tool bar named by its title, with its buttons in it
    When "Main.ljos" is loaded
    Then the accessibility tree has a "toolbar" named "Acme"
    And the "button" named "Docs" is inside the "toolbar" named "Acme"
    And the "button" named "Sign in" is inside the "toolbar" named "Acme"
    And the accessibility tree has a "heading" named "Acme"

  Scenario: A click on a link of the centre runs it
    When "Main.ljos" is loaded
    And the user clicks the "button" "Docs"
    Then the property "log" of "root" is "docs;"

  Scenario: Tab goes along the bar from the start to the end
    When "Main.ljos" is loaded
    And the user presses "Tab"
    Then the accessibility tree's focus is the "button" named "Docs"
    When the user presses "Tab"
    Then the accessibility tree's focus is the "button" named "Sign in"
    When the user presses "Space"
    Then the property "log" of "root" is "sign in;"

  Scenario: Where the centre has no room it gives way, and the start and the end stay
    When "Main.ljos" is loaded
    And the property "span" of "root" is set to 220
    Then the property "centerShown" of "bar" is false
    And the accessibility tree has no "button" named "Docs"
    And the accessibility tree has a "button" named "Sign in"
    When the property "span" of "root" is set to 400
    Then the property "centerShown" of "bar" is true

  Scenario: A coloured bar is drawn in its colour, and its title in the colour read on it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "ground" of "coloured" is "#605dff"
    And the property "ink" of "coloured" is "#edf1fe"

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "ground" of "bar" is "#1d232a"
    When the property "pick" of "root" is set to "cupcake"
    Then the property "ground" of "bar" is not "#1d232a"

  Rule: A using file changes how a navbar looks without an edit to it

    Scenario: A navbar takes its own colours, padding, corners and type
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            Navbar {
                objectName: "own"; width: 400; title: "Acme"
                ground: "#101820"; ink: "#f2aa4c"; line: "#f2aa4c"
                padding: 24; radius: 12; font.pixelSize: 22; font.weight: Font.Black
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "fill" of "own" is "#101820"
      And the property "radius" of "own" is 12
      And the property "children.0.fill" of "own" is "#f2aa4c"
      And the property "children.1.x" of "own" is 24
      And the property "children.1.children.1.color" of "own" is "#f2aa4c"
      And the property "children.1.children.1.font.pixelSize" of "own" is 22
      And the property "children.1.children.1.font.weight" of "own" is 900
