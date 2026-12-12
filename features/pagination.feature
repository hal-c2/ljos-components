# Sources: docs/DESIGN.md (Pagination); daisyUI's pagination
# (https://daisyui.com/components/pagination/), shadcn/ui's pagination
# (https://ui.shadcn.com/docs/components/pagination)
@ljos-only
Feature: Pagination
  A pager moves through numbered pages: Previous, the numbers and Next. A
  long run keeps the first, the last and the pages around the current one,
  with an ellipsis for each run left out. The current page says so, and
  Previous and Next are off at either end.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 200
          Pagination {
              objectName: "pager"
              pages: 10
              page: 1
          }
      }
      """

  Scenario: A pager reads as a group of page buttons, the current one said
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Pagination"
    And the "button" named "Page 1" is inside the "group" named "Pagination"
    And the "button" named "Page 1" is described as "Current page"
    And the "button" named "Page 2" is described as ""
    And the "button" named "Previous page" is disabled
    And the accessibility tree has a "button" named "Page 5"
    And the accessibility tree has no "button" named "Page 6"
    And the accessibility tree has a "button" named "Page 10"

  Scenario: A click on a number goes to that page and moves the window
    When "Main.ljos" is loaded
    And the window is 600 by 200 pixels
    And the user clicks the "button" "Page 5"
    Then the property "page" of "pager" is 5
    And the "button" named "Page 5" is described as "Current page"
    And the accessibility tree has a "button" named "Page 6"
    And the accessibility tree has no "button" named "Page 2"

  Scenario: Next and Previous step a page, and stop at the ends
    When "Main.ljos" is loaded
    And the window is 600 by 200 pixels
    And the user clicks the "button" "Next page"
    And the user clicks the "button" "Next page"
    Then the property "page" of "pager" is 3
    When the user clicks the "button" "Previous page"
    Then the property "page" of "pager" is 2
    When the user clicks the "button" "Page 10"
    Then the "button" named "Next page" is disabled
    And the accessibility tree has a "button" named "Page 6"

  Scenario: Space on a focused page button goes to it
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Tab"
    And the user presses "Space"
    Then the property "page" of "pager" is 2

  Scenario: A named theme restyles the pager
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 100
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Pagination { pages: 3 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "ink" of "previous" is "#ecf9ff"

  Rule: A using file changes how a pager looks without an edit to it

    Scenario: A pager takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 200
            Pagination {
                objectName: "pg"; pages: 5; page: 2
                ink: "#ff0000"; line: "#00ff00"; radius: 2; font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "ink" of "previous" is "#ff0000"
      And the property "background.topLeftRadius" of "previous" is 2
      And the property "contentItem.color" of "pg-1" is "#ff0000"
      And the property "contentItem.font.pixelSize" of "pg-1" is 20
      And the property "background.border.color" of "pg-2" is "#00ff00"
      And the property "background.topLeftRadius" of "pg-2" is 2
