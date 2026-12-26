# Sources: docs/DESIGN.md (Breadcrumb); daisyUI's breadcrumbs
# (https://daisyui.com/components/breadcrumbs/), shadcn/ui's breadcrumb
# (https://ui.shadcn.com/docs/components/breadcrumb)
@ljos-only
Feature: Breadcrumb
  A breadcrumb shows where a page sits: links to the pages above it, and
  the page itself last, not a link. A click on a link says which; a long
  trail folds its middle into an ellipsis that a click opens.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          objectName: "root"
          property int went: -1
          Breadcrumb {
              objectName: "trail"
              width: 580
              items: ["Home", "Library", "Books", "Fiction", "Novels"]
              maxItems: 4
              onActivated: (index: int) => parent.went = index
          }
      }
      """

  Scenario: A breadcrumb reads as a group of links, the page itself last
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Breadcrumb"
    And the "link" named "Home" is inside the "group" named "Breadcrumb"
    And the accessibility tree has a "link" named "Fiction"
    And the accessibility tree has no "link" named "Novels"
    And the accessibility tree has a "label" named "Novels"
    And the "label" named "Novels" is described as "Current page"

  Scenario: A click on a link says which page it leads to
    When "Main.ljos" is loaded
    And the user clicks the "link" "Fiction"
    Then the property "went" of "root" is 3

  Scenario: A long trail folds its middle, and the ellipsis opens it
    When "Main.ljos" is loaded
    Then the accessibility tree has no "link" named "Library"
    And the "button" named "Show 2 more" is expandable
    When the user clicks the "button" "Show 2 more"
    Then the accessibility tree has a "link" named "Library"
    And the accessibility tree has a "link" named "Books"
    And the accessibility tree has no "button" named "Show 2 more"
    When the user clicks the "link" "Books"
    Then the property "went" of "root" is 2

  Scenario: Return on a focused link follows it
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Return"
    Then the property "went" of "root" is 0

  Scenario: With no width given, a trail is one line, as wide as its steps
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Breadcrumb { objectName: "b"; items: ["Home", "Components", "Breadcrumb"] }
          Breadcrumb { objectName: "none" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "b" is 30
    And the property "width" of "b" is at least 150
    And the property "children.0.children.1.y" of "b" is 0
    And the property "children.0.children.2.y" of "b" is 0
    And the property "width" of "none" is 0

  Scenario: A trail with no width of its own stays one line as it opens
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Breadcrumb { objectName: "b"; items: ["Home", "Library", "Books", "Fiction", "Novels"]; maxItems: 4 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "b" is 30
    When the user clicks the "button" "Show 2 more"
    Then the property "height" of "b" is 30
    And the property "width" of "b" is at least 250

  Scenario: A trail wraps where the width it is given is too small
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Breadcrumb { objectName: "b"; width: 130; items: ["Home", "Components", "Breadcrumb"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "b" is at least 60
    And the property "width" of "b" is 130
    And the property "implicitWidth" of "b" is at least 150

  Scenario: A named theme restyles the breadcrumb
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 100
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Breadcrumb { items: ["Home", "Here"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "color" of "current page" is "#ecf9ff"

  Rule: A using file changes how a breadcrumb looks without an edit to it

    Scenario: A breadcrumb takes its own colours, separator, spacing and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 200
            Breadcrumb {
                objectName: "b"; width: 400
                items: ["Home", "Docs", "Report"]
                ink: "#111111"; linkInk: "#0e7c66"; iconName: "slash"; spacing: 10
                font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "color" of "current page" is "#111111"
      And the property "font.pixelSize" of "current page" is 20
      And the property "children.0.children.0.children.0.contentItem.children.0.color" of "b" is "#0e7c66"
      And the property "children.0.children.0.children.0.contentItem.children.0.font.pixelSize" of "b" is 20
      And the property "children.0.children.0.children.2.name" of "b" is "slash"
      And the property "children.0.children.0.children.2.own" of "b" is "M22 2 2 22"
      And the property "children.0.spacing" of "b" is 10
