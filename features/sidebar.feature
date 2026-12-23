# Sources: docs/DESIGN.md (Menu / Navbar / Dock / Sidebar …); shadcn/ui's sidebar
# (https://ui.shadcn.com/docs/components/sidebar), daisyUI's drawer (https://daisyui.com/components/drawer/)
@ljos-only
Feature: Sidebar
  A column down the side of an app holds its menus. It collapses to a
  rail of icons whose links a screen reader still reads by name, and on a
  phone it is a sheet from the left. It narrows and widens; with reduced
  motion it takes its new width at once and what it holds fades in.

  Background:
    Given the files of the directory "../Ljos"
    And the file "SideToggle.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Button {
          id: toggle
          objectName: "toggle"
          required property Sidebar side
          text: "Toggle sidebar"
          iconName: "panel-left"
          square: true
          Accessible.expandable: true
          Accessible.expanded: side.mobile ? side.sheetOpen : side.expanded
          onClicked: toggle.side.toggle()
      }
      """
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property bool phone: false
          property string log: ""
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Sidebar {
              id: side; objectName: "side"; height: 400
              label: "Workspace"
              mobile: root.phone
              Menu {
                  label: "Platform"
                  MenuLink { objectName: "home"; text: "Home"; iconName: "house"; current: true; onClicked: root.log += "home;" }
                  MenuLink { text: "Inbox"; iconName: "inbox" }
              }
          }
          SideToggle { x: 300; focus: true; side: side }
          Sidebar { objectName: "auto"; y: 400; label: "Auto" }
      }
      """

  Scenario: A screen reader meets the sidebar by its name, with its links in it
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Workspace"
    And the "list" named "Platform" is inside the "group" named "Workspace"
    And the "button" named "Toggle sidebar" is expanded
    When the user clicks the "link" "Home"
    Then the property "log" of "root" is "home;"

  Scenario: The toggle narrows it to a rail of icons whose links are still read by name
    When "Main.ljos" is loaded
    And the user clicks the "button" "Toggle sidebar"
    And 60 milliseconds pass
    Then the property "growing" of "side" is true
    And the property "width" of "side" is at least 100
    When 500 milliseconds pass
    Then the property "width" of "side" is 58
    And the property "compact" of "home" is true
    And the "button" named "Toggle sidebar" is not expanded
    And the accessibility tree has a "link" named "Home"
    When the user presses "Space"
    And 500 milliseconds pass
    Then the property "width" of "side" is 256
    And the property "compact" of "home" is false

  Scenario: With reduced motion it takes its new width at once and what it holds fades in
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "button" "Toggle sidebar"
    And 40 milliseconds pass
    Then the property "growing" of "side" is false
    And the property "fading" of "side" is true
    And the property "width" of "side" is 58
    And the property "opacity" of "sidebar-panel" is not 1
    When 500 milliseconds pass
    Then the property "opacity" of "sidebar-panel" is 1

  Scenario: On a phone it is a sheet from the left that the toggle opens and Escape shuts
    When "Main.ljos" is loaded
    And the property "phone" of "root" is set to true
    Then the accessibility tree has no "group" named "Workspace"
    And the accessibility tree has no "link" named "Home"
    When the user clicks the "button" "Toggle sidebar"
    And 500 milliseconds pass
    Then the accessibility tree has a "dialog" named "Workspace"
    And the accessibility tree has a "link" named "Home"
    And the "list" named "Platform" is inside the "dialog" named "Workspace"
    When the user presses "Escape"
    And 500 milliseconds pass
    Then the property "sheetOpen" of "side" is false
    And the accessibility tree has no "dialog" named "Workspace"

  Scenario: Where the window is as narrow as a phone it is a sheet by itself
    When "Main.ljos" is loaded
    Then the property "mobile" of "auto" is true
    And the accessibility tree has no "group" named "Auto"

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "fill" of "side" is "#191e24"
    When the property "pick" of "root" is set to "cupcake"
    Then the property "fill" of "side" is not "#191e24"

  Rule: A using file changes how a sidebar looks without an edit to it

    Scenario: A sidebar takes its own fill, edge, widths and spacing
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 400
            Sidebar {
                objectName: "s"; height: 400; mobile: false
                ground: "#f3efe6"; line: "#ff0000"; full: 300; rail: 64; padding: 12; spacing: 20
                Menu { label: "One"; MenuLink { text: "Home" } }
                Menu { label: "Two"; MenuLink { text: "Inbox" } }
            }
        }
        """
      When "Own.ljos" is loaded
      And 600 milliseconds pass
      Then the property "fill" of "s" is "#f3efe6"
      And the property "width" of "s" is 300
      And the property "children.0.fill" of "s" is "#ff0000"
      And the property "children.1.x" of "sidebar-panel" is 12
      And the property "children.1.spacing" of "sidebar-panel" is 20
