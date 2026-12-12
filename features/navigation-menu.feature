# Sources: docs/DESIGN.md (Navigation menu); shadcn/ui's navigation menu
# (https://ui.shadcn.com/docs/components/navigation-menu), daisyUI's menu
# (https://daisyui.com/components/menu/)
@ljos-only
Feature: Navigation menu
  A navigation menu is a list of links across the top of a site; some of
  its titles open a panel of links, each with a line about where it leads.
  A click or a moment's pointing opens a panel, pointing at another title
  while one is open opens that one, the keyboard goes into a panel and
  back, and reduced motion fades a panel in rather than growing it.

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
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          NavigationMenu {
              id: nav
              objectName: "nav"
              label: "Main"
              NavigationItem {
                  objectName: "start"
                  title: "Start"
                  focus: true
                  panelWidth: 300
                  NavigationLink { objectName: "intro"; text: "Introduction"; description: "What it is."; onClicked: root.log += "intro;" }
                  NavigationLink { text: "Install"; description: "How to add it."; onClicked: root.log += "install;" }
              }
              NavigationItem {
                  objectName: "parts"
                  title: "Parts"
                  columns: 2
                  panelWidth: 360
                  NavigationLink { objectName: "alert"; text: "Alert"; description: "A message." }
                  NavigationLink { objectName: "tabs"; text: "Tabs"; description: "Pages." }
              }
              MenuLink { objectName: "docs"; text: "Docs"; onClicked: root.log += "docs;" }
          }
      }
      """

  Scenario: It is a list of titles that open panels, and plain links
    When "Main.ljos" is loaded
    Then the accessibility tree has a "list" named "Main"
    And the "button" named "Start" is inside the "list" named "Main"
    And the "link" named "Docs" is inside the "list" named "Main"
    And the "button" named "Start" is expandable
    And the "button" named "Start" is not expanded

  Scenario: A click opens a panel of links below its title, and a link runs
    When "Main.ljos" is loaded
    And the user clicks the "button" "Start"
    And 300 milliseconds pass
    Then the property "isOpen" of "start" is true
    And the "button" named "Start" is expanded
    And the property "y" of "start-panel" is at least 30
    And the "link" named "Introduction" is described as "What it is."
    When the user clicks the "link" "Install"
    Then the property "log" of "root" is "install;"

  Scenario: A panel's links share its width in columns, fewer where it is narrow
    When "Main.ljos" is loaded
    Then the property "width" of "alert" is 170
    And the property "width" of "intro" is 284
    When the property "columns" of "parts" is set to 3
    Then the property "width" of "alert" is 170

  Scenario: Pointing at another title while a panel is open opens that one
    When "Main.ljos" is loaded
    And the user clicks the "button" "Start"
    And 300 milliseconds pass
    And the user moves the pointer to 110, 20
    And 300 milliseconds pass
    Then the property "x" of "parts" is at most 100
    And the property "openIndex" of "nav" is 1
    And the property "isOpen" of "parts" is true
    And the property "isOpen" of "start" is false

  Scenario: The keyboard goes into a panel and Escape gives it back
    When "Main.ljos" is loaded
    And the user presses "Right"
    Then the accessibility tree's focus is the "button" named "Parts"
    When the user presses "Left"
    And the user presses "Down"
    And 300 milliseconds pass
    Then the accessibility tree's focus is the "link" named "Introduction"
    When the user presses "Space"
    Then the property "log" of "root" is "intro;"
    When the user presses "Escape"
    And 100 milliseconds pass
    Then the property "isOpen" of "start" is false
    And the accessibility tree's focus is the "button" named "Start"

  Scenario: With reduced motion a panel fades in at its own size
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user presses "Space"
    And 50 milliseconds pass
    Then the property "zooming" of "start-panel" is false
    And the property "opacity" of "start-panel" is at most 0.99
    And the property "scale" of "start-panel" is 1
    When 300 milliseconds pass
    Then the property "opacity" of "start-panel" is 1

  Scenario: A named theme restyles its panel
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "surface" of "start-panel" is "#1d232a"

  Rule: A using file changes how a navigation menu looks without an edit to it

    Scenario: A navigation menu, its titles and its links take their own colours and measures
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 400
            NavigationMenu {
                objectName: "n"; spacing: 12
                NavigationItem {
                    objectName: "docs"; title: "Docs"
                    ground: "#fff4d6"; ink: "#7a4b00"; muted: "#ff0000"; radius: 999; padding: 20; spacing: 9; font.italic: true
                    NavigationLink {
                        objectName: "intro"; text: "Introduction"; description: "What it is."
                        ground: "#f3efe6"; ink: "#003366"; muted: "#00ff00"; radius: 0; padding: 14; font.pixelSize: 16
                    }
                }
                NavigationItem { title: "Blog" }
            }
        }
        """
      When "Own.ljos" is loaded
      And 300 milliseconds pass
      Then the property "children.0.spacing" of "n" is 12
      And the property "background.fill" of "docs" is "#fff4d6"
      And the property "background.radius" of "docs" is 999
      And the property "leftPadding" of "docs" is 20
      And the property "contentItem.children.0.children.0.color" of "docs" is "#7a4b00"
      And the property "contentItem.children.0.children.0.font.italic" of "docs" is true
      And the property "contentItem.children.0.children.1.color" of "docs" is "#ff0000"
      And the property "parent.spacing" of "intro" is 9
      And the property "background.fill" of "intro" is "#f3efe6"
      And the property "background.radius" of "intro" is 0
      And the property "contentItem.x" of "intro" is 14
      And the property "contentItem.children.0.children.1.children.0.color" of "intro" is "#003366"
      And the property "contentItem.children.0.children.1.children.0.font.pixelSize" of "intro" is 16
      And the property "contentItem.children.0.children.1.children.1.color" of "intro" is "#00ff00"
