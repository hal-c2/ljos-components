# Sources: docs/DESIGN.md (Menu / Navbar …); daisyUI's menu (https://daisyui.com/components/menu/),
# shadcn/ui's sidebar menu (https://ui.shadcn.com/docs/components/sidebar)
@ljos-only
Feature: Menu
  A list of links down a column or along a row, under titles, with groups
  that open on more links. A screen reader meets a list named by its label
  with links in it, the one for the page shown read as selected, and a
  group read as a button that is expanded or not. In a column a group
  grows open in place; with reduced motion it is open at once and its
  links fade in. Along a row a group opens in a panel below it.

  Background:
    Given the files of the directory "../Ljos"
    And the file "SiteRow.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Menu {
          id: site
          objectName: "site"
          label: "Site"
          horizontal: true
          size: "sm"
          signal blog()
          MenuLink { objectName: "docs"; text: "Docs" }
          MenuGroup {
              objectName: "more"
              text: "More"
              MenuLink { text: "Blog"; onClicked: site.blog() }
          }
      }
      """
    And the file "Rail.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Menu {
          objectName: "rail"
          label: "Rail"
          compact: true
          MenuLink { objectName: "home"; text: "Home"; iconName: "house" }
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
          property string log: ""
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Menu {
              objectName: "mail"; label: "Mail"; width: 240
              MenuTitle { text: "Mail" }
              MenuLink { objectName: "inbox"; text: "Inbox"; iconName: "inbox"; current: true; color: "primary"; focus: true; onClicked: root.log += "inbox;" }
              MenuLink { objectName: "sent"; text: "Sent"; onClicked: root.log += "sent;" }
              MenuGroup {
                  objectName: "labels"
                  text: "Labels"
                  MenuLink { text: "Work"; onClicked: root.log += "work;" }
                  MenuLink { text: "Family" }
              }
          }
          SiteRow { x: 250; y: 300; onBlog: root.log += "blog;" }
          Rail { x: 260; y: 0 }
      }
      """

  Scenario: A screen reader meets a list of links, the page shown selected, and a group shut
    When "Main.ljos" is loaded
    Then the accessibility tree has a "list" named "Mail"
    And the "link" named "Inbox" is inside the "list" named "Mail"
    And the "link" named "Inbox" is selected
    And the "link" named "Sent" is not selected
    And the accessibility tree has a "heading" named "Mail"
    And the "button" named "Labels" is expandable
    And the "button" named "Labels" is not expanded
    And the accessibility tree has no "link" named "Work"

  Scenario: A name set on a group is what its button is called
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          MenuGroup { width: 200; text: "More"; Accessible.name: "More labels"; MenuLink { text: "Work" } }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "button" named "More labels"
    And the accessibility tree has no "group" named "More labels"
    And the accessibility tree has no "button" named "More"

  Scenario: A click on a link runs it, and Tab goes on to the next
    When "Main.ljos" is loaded
    And the user clicks the "link" "Sent"
    Then the property "log" of "root" is "sent;"
    When the user presses "Tab"
    Then the accessibility tree's focus is the "button" named "Labels"

  Scenario: Space opens a group in place, and it grows open
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Tab"
    And the user presses "Space"
    And 60 milliseconds pass
    Then the property "expanded" of "labels" is true
    And the property "growing" of "labels" is true
    And the property "reveal" of "labels" is not 1
    When 500 milliseconds pass
    Then the property "reveal" of "labels" is 1
    And the "button" named "Labels" is expanded
    And the accessibility tree has a "link" named "Work"
    When the user clicks the "link" "Work"
    Then the property "log" of "root" is "work;"
    When the user clicks the "button" "Labels"
    And 500 milliseconds pass
    Then the property "reveal" of "labels" is 0
    And the accessibility tree has no "link" named "Work"

  Scenario: With reduced motion a group is open at once and its links fade in, and fade before it shuts
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "button" "Labels"
    And 40 milliseconds pass
    Then the property "growing" of "labels" is false
    And the property "fading" of "labels" is true
    And the property "reveal" of "labels" is 1
    And the property "shown" of "labels" is not 1
    When 500 milliseconds pass
    Then the property "shown" of "labels" is 1
    When the user clicks the "button" "Labels"
    And 30 milliseconds pass
    Then the property "reveal" of "labels" is 1
    And the property "shown" of "labels" is not 1
    When 500 milliseconds pass
    Then the property "reveal" of "labels" is 0
    And the property "shown" of "labels" is 0

  Scenario: Along a row a group opens in a panel below it with the keyboard in it, and Escape shuts it
    When "Main.ljos" is loaded
    And the user clicks the "button" "More"
    And 300 milliseconds pass
    Then the property "expanded" of "more" is true
    And the accessibility tree has a "link" named "Blog"
    And the accessibility tree's focus is the "link" named "Blog"
    When the user presses "Space"
    Then the property "log" of "root" is "blog;"
    When the user presses "Escape"
    And 300 milliseconds pass
    Then the property "expanded" of "more" is false
    And the accessibility tree has no "link" named "Blog"

  Scenario: The menu sets how its links are drawn
    When "Main.ljos" is loaded
    Then the property "vertical" of "docs" is false
    And the property "size" of "docs" is "sm"
    And the property "vertical" of "sent" is true
    And the property "compact" of "home" is true
    And the property "width" of "home" is 40
    And the accessibility tree has a "link" named "Home"

  Scenario: A menu given no width has room for the links its groups open on
    Given the file "Wide.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 400
          Menu {
              id: menu
              objectName: "menu"
              readonly property bool room: far.width >= far.implicitWidth && far.implicitWidth > 200
              MenuGroup {
                  objectName: "labels"; text: "Labels"
                  MenuLink { id: far; text: "Everything written since the last meeting" }
              }
          }
      }
      """
    When "Wide.ljos" is loaded
    Then the property "room" of "menu" is true
    When the property "expanded" of "labels" is set to true
    And 400 milliseconds pass
    Then the property "room" of "menu" is true
    And the log has no warnings

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    Then the property "ground" of "inbox" is "#605dff"
    And the property "ink" of "inbox" is "#edf1fe"
    When the property "pick" of "root" is set to "cupcake"
    Then the property "ground" of "inbox" is not "#605dff"

  Rule: A using file changes how a menu looks without an edit to it

    Scenario: A menu, its links and its groups take their own colours and measures
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            Menu {
                objectName: "m"; width: 300
                ground: "#f3efe6"; radius: 4; padding: 12; spacing: 6
                MenuLink {
                    objectName: "drafts"; text: "Drafts"; iconName: "file"
                    ground: "#fff4d6"; ink: "#7a4b00"; radius: 999; padding: 16; font.weight: Font.Bold
                }
                MenuGroup {
                    objectName: "g"; text: "Labels"; expanded: true
                    ink: "#003366"; line: "#ff0000"; radius: 0; font.italic: true
                    MenuLink { text: "Work" }
                }
            }
        }
        """
      When "Own.ljos" is loaded
      And 300 milliseconds pass
      Then the property "fill" of "m" is "#f3efe6"
      And the property "radius" of "m" is 4
      And the property "children.0.x" of "m" is 12
      And the property "children.0.spacing" of "m" is 6
      And the property "background.fill" of "drafts" is "#fff4d6"
      And the property "background.radius" of "drafts" is 999
      And the property "leftPadding" of "drafts" is 16
      And the property "contentItem.children.0.children.1.color" of "drafts" is "#7a4b00"
      And the property "contentItem.children.0.children.1.font.weight" of "drafts" is 700
      And the property "children.0.children.0.background.radius" of "g" is 0
      And the property "children.0.children.0.contentItem.children.0.children.1.color" of "g" is "#003366"
      And the property "children.0.children.0.contentItem.children.0.children.1.font.italic" of "g" is true
      And the property "children.0.children.1.children.0.fill" of "g" is "#ff0000"
