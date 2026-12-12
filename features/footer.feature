# Sources: docs/DESIGN.md (Footer / Hero); daisyUI's footer
# (https://daisyui.com/components/footer/)
@ljos-only
Feature: Footer
  A footer is the foot of a page: columns of links under their titles,
  side by side where they fit and one under another in a narrow window,
  and a note under them. A screen reader reads each column as a list
  named by its title, with a heading and links; a click or the keyboard
  follows a link. It has no motion of its own.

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
          property real across: 400
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Footer {
              id: foot
              objectName: "foot"
              label: "Site"
              width: root.across
              note: "© Acme"
              breakpoint: 500
              FooterColumn {
                  objectName: "company"
                  title: "Company"
                  FooterLink { objectName: "about"; text: "About"; onClicked: root.log += "about;" }
                  FooterLink { text: "Jobs"; onClicked: root.log += "jobs;" }
              }
              FooterColumn {
                  objectName: "legal"
                  title: "Legal"
                  FooterLink { text: "Terms"; onClicked: root.log += "terms;" }
              }
          }
      }
      """

  Scenario: Its columns are lists of links under a heading
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Site"
    And the accessibility tree has a "list" named "Company"
    And the "heading" named "Company" is inside the "list" named "Company"
    And the "link" named "Jobs" is inside the "list" named "Company"
    And the accessibility tree has a "link" named "Terms"

  Scenario: A click follows a link
    When "Main.ljos" is loaded
    And the user clicks the "link" "Jobs"
    Then the property "log" of "root" is "jobs;"

  Scenario: The keyboard reaches a link, underlines it and follows it
    When "Main.ljos" is loaded
    And the user presses "Tab"
    Then the accessibility tree's focus is the "link" named "About"
    And the property "underlined" of "about" is true
    When the user presses "Space"
    Then the property "log" of "root" is "about;"

  Scenario: In a narrow window the columns stand one under another
    When "Main.ljos" is loaded
    Then the property "horizontal" of "foot" is false
    And the property "y" of "legal" is at least 60
    When the property "across" of "root" is set to 600
    Then the property "horizontal" of "foot" is true
    And the property "y" of "legal" is 0

  Scenario: A named theme restyles it
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "fill" of "foot" is "#191e24"

  Rule: A using file changes how a footer looks without an edit to it

    Scenario: A footer, its columns and links take their own colours and measures
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 800; height: 600
            Footer {
                objectName: "f"; width: 800
                note: "© 2026"
                ground: "#101820"; ink: "#f2aa4c"; line: "#ff0000"; padding: 16; spacing: 64
                font.italic: true
                FooterColumn {
                    objectName: "c"; title: "Company"; linkSpacing: 20
                    font.pixelSize: 18
                    FooterLink { objectName: "about"; text: "About us"; font.weight: Font.Bold }
                    FooterLink { text: "Jobs" }
                }
                FooterColumn { title: "Legal"; FooterLink { text: "Terms" } }
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "fill" of "f" is "#101820"
      And the property "children.0.x" of "f" is 16
      And the property "children.0.children.0.spacing" of "f" is 64
      And the property "children.0.children.1.fill" of "f" is "#ff0000"
      And the property "children.0.children.2.color" of "f" is "#f2aa4c"
      And the property "children.0.children.2.font.italic" of "f" is true
      And the property "children.0.font.pixelSize" of "c" is 18
      And the property "children.1.spacing" of "c" is 20
      And the property "contentItem.color" of "about" is "#f2aa4c"
      And the property "contentItem.font.weight" of "about" is 700
