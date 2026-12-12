# Sources: docs/DESIGN.md (Table); daisyUI's table (https://daisyui.com/components/table/),
# shadcn/ui's table and data table (https://ui.shadcn.com/docs/components/data-table)
@ljos-only
Feature: Table
  A table reads as column headers over rows of cells. A sortable column's
  header sorts its rows on a click, ascending, then descending, then as
  they came, and says how it is sorted; a click, Space or Return selects
  a row, and a screen reader hears that the row is selected.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          objectName: "root"
          readonly property string first: t.rows[t.order[0] ?? 0]?.name ?? ""
          property int opened: -1
          Table {
              id: t
              objectName: "people"
              width: 360; height: 240
              label: "People"
              selection: "multiple"
              zebra: true
              columns: [{ key: "name", title: "Name", sortable: true },
                        { key: "age", title: "Age", sortable: true, align: "end" },
                        { key: "city", title: "City" }]
              rows: [{ name: "Cleo", age: 41, city: "Oslo" },
                     { name: "ann", age: 9, city: "Lima" },
                     { name: "Bo", age: 30, city: "Pune" }]
              onActivated: (index: int) => parent.opened = index
          }
      }
      """

  Scenario: A table reads as headers, rows and cells
    When "Main.ljos" is loaded
    Then the accessibility tree has a "table" named "People"
    And the accessibility tree has a "columnheader" named "Age"
    And the accessibility tree has a "row" named "Cleo"
    And the accessibility tree has a "cell" named "Lima"
    And the "row" named "Cleo" is inside the "table" named "People"
    And the "columnheader" named "Name" is described as "Sortable"

  Scenario: A click on a header sorts by it, then the other way, then not at all
    When "Main.ljos" is loaded
    And the user clicks the "columnheader" "Name"
    Then the property "first" of "root" is "ann"
    And the "columnheader" named "Name" is described as "Sorted ascending"
    When the user clicks the "columnheader" "Name"
    Then the property "first" of "root" is "Cleo"
    And the "columnheader" named "Name" is described as "Sorted descending"
    When the user clicks the "columnheader" "Name"
    Then the property "first" of "root" is "Cleo"
    And the "columnheader" named "Name" is described as "Sortable"

  Scenario: Numbers sort by value
    When "Main.ljos" is loaded
    And the user clicks the "columnheader" "Age"
    Then the property "first" of "root" is "ann"
    When the user clicks the "columnheader" "Age"
    Then the property "first" of "root" is "Cleo"

  Scenario: A column without a sort ignores a click
    When "Main.ljos" is loaded
    And the user clicks the "columnheader" "City"
    Then the property "first" of "root" is "Cleo"
    And the "columnheader" named "City" is described as ""

  Scenario: A click selects a row, and another click lets it go
    When "Main.ljos" is loaded
    And the user clicks the "row" "Bo"
    Then the "row" named "Bo" is selected
    And the "row" named "Cleo" is not selected
    When the user clicks the "row" "Cleo"
    Then the "row" named "Bo" is selected
    And the "row" named "Cleo" is selected
    And the property "selected" of "people" is [2, 0]
    When the user clicks the "row" "Bo"
    Then the property "selected" of "people" is [0]
    And the "row" named "Bo" is not selected

  Scenario: The arrow keys move along the rows, Space selects and Return opens
    When "Main.ljos" is loaded
    And the user clicks the "row" "Cleo"
    And the user presses "Down"
    And the user presses "Space"
    Then the "row" named "ann" is selected
    When the user presses "Down"
    And the user presses "Return"
    Then the property "opened" of "root" is 2
    And the "row" named "Bo" is selected

  Scenario: The selection follows the rows through a sort
    When "Main.ljos" is loaded
    And the user clicks the "row" "Bo"
    And the user clicks the "columnheader" "Name"
    Then the property "selected" of "people" is [2]

  Scenario: A named theme restyles the table
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Table {
              objectName: "t"
              width: 300; height: 200
              columns: [{ key: "a", title: "A" }]
              rows: [{ a: "x" }]
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "fill" of "t" is "#1d232a"

  Rule: A using file changes how a table looks without an edit to it

    Scenario: A table takes its own colours, corners, padding and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Table {
                objectName: "t"
                width: 300; height: 200
                columns: [{ key: "a", title: "A" }]
                rows: [{ a: "x" }]
                ground: "#fafafa"; ink: "#111111"; line: "#ff8800"; headerGround: "#eeeeee"
                radius: 2; padding: 20; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "fill" of "t" is "#fafafa"
      And the property "children.2.border.color" of "t" is "#ff8800"
      And the property "children.2.radius" of "t" is 2
      And the property "children.0.item.fill" of "t" is "#eeeeee"
      And the property "children.0.color" of "t-0-0" is "#111111"
      And the property "children.0.x" of "t-0-0" is 20
      And the property "children.0.font.pixelSize" of "t-0-0" is 18

    Scenario: A table's cells are drawn by the app's own delegate
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        import "Ljos/Components/table.ts" as T
        Item {
            width: 400; height: 300
            Table {
                objectName: "t"
                width: 300; height: 200
                columns: [{ key: "a", title: "A" }, { key: "b", title: "B" }]
                rows: [{ a: "x", b: 2 }]
                delegate: Component {
                    Text {
                        required property T.CellData modelData
                        required property int index
                        objectName: `own-${modelData.rowIndex}-${index}`
                        width: modelData.width
                        text: modelData.text.toUpperCase()
                    }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "text" of "own-0-0" is "X"
      And the property "text" of "own-0-1" is "2"
      And the property "width" of "own-0-1" is at least 100
