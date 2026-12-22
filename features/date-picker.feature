# Sources: docs/DESIGN.md (Date picker), docs/design/motion.md; shadcn/ui's
# date picker and calendar (https://ui.shadcn.com/docs/components/date-picker),
# daisyUI's calendar (https://daisyui.com/components/calendar/)
@ljos-only
Feature: Date picker
  A date picker is a field that shows a date and opens a calendar under
  it. The calendar shows a month as six weeks, starting on the locale's
  first day of the week; Previous and Next turn the month. With the
  keyboard on the days, the arrows move by a day or a week, Page Up and
  Page Down by a month, Home and End to the ends of the week, and Return
  picks. A pick sets the date, writes it in the locale's long pattern and
  closes the calendar; Escape closes it as it was. A screen reader hears a
  button named by the label that says whether it is expanded, a table
  named for the month, and each day as a button named by its full date,
  the picked one selected and today described so. With reduced motion the
  calendar fades in and does not grow.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string got: ""
          DatePicker {
              objectName: "picker"
              x: 20; y: 20
              label: "Due"
              today: ({ year: 2026, month: 3, day: 10 })
              date: ({ year: 2026, month: 3, day: 15 })
              onPicked: root.got = `${date.year}-${date.month}-${date.day}`
          }
      }
      """

  Scenario: The field reads as a button that opens a calendar
    When "Main.ljos" is loaded
    Then the "button" named "Due" is expandable
    And the "button" named "Due" is not expanded
    And the "button" named "Due" is described as "Sunday, March 15, 2026"
    When the user clicks the "button" "Due"
    And 300 milliseconds pass
    Then the "button" named "Due" is expanded
    And the accessibility tree has a "table" named "March 2026"
    And the "button" named "Sunday, March 15, 2026" is selected
    And the "button" named "Tuesday, March 10, 2026" is described as "Today"

  Scenario: The week starts on the locale's first day, with the days around the month filling it
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    Then the accessibility tree has a "columnheader" named "Sunday"
    And the accessibility tree has a "button" named "Sunday, March 1, 2026"
    And the accessibility tree has a "button" named "Saturday, April 11, 2026"
    And the accessibility tree has no "button" named "Saturday, February 28, 2026"

  Scenario: A click on a day picks it and closes the calendar
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user clicks the "button" "Friday, March 20, 2026"
    And 300 milliseconds pass
    Then the property "got" of "root" is "2026-3-20"
    And the "button" named "Due" is not expanded
    And the "button" named "Due" is described as "Friday, March 20, 2026"

  Scenario: The arrows move over the days and Return picks
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "Right"
    And the user presses "Down"
    And the user presses "Left"
    And the user presses "Left"
    And the user presses "Up"
    And the user presses "Return"
    And 300 milliseconds pass
    Then the property "got" of "root" is "2026-3-14"

  Scenario: Page Down turns to the next month and Home goes to the start of the week
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "PageDown"
    Then the accessibility tree has a "table" named "April 2026"
    When the user presses "Home"
    And the user presses "Return"
    Then the property "got" of "root" is "2026-4-12"

  Scenario: Shift with Page Up turns back a year, and a long month's last day becomes a short one's
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string got: ""
          DatePicker {
              objectName: "picker"
              x: 20; y: 20
              label: "Due"
              date: ({ year: 2024, month: 3, day: 31 })
              onPicked: root.got = `${date.year}-${date.month}-${date.day}`
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "PageUp"
    And the user presses "Return"
    Then the property "got" of "root" is "2024-2-29"
    When the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "Shift+PageUp"
    And the user presses "Return"
    Then the property "got" of "root" is "2023-2-28"

  Scenario: Next month turns the month without picking
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user clicks the "button" "Next month"
    Then the accessibility tree has a "table" named "April 2026"
    And the property "got" of "root" is ""
    When the user clicks the "button" "Previous month"
    Then the accessibility tree has a "table" named "March 2026"

  Scenario: Escape closes the calendar and keeps the date
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "Right"
    And the user presses "Escape"
    And 300 milliseconds pass
    Then the "button" named "Due" is not expanded
    And the "button" named "Due" is described as "Sunday, March 15, 2026"
    And the property "got" of "root" is ""

  Scenario: Return on the field opens the calendar with the keyboard on the picked day
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Return"
    And 300 milliseconds pass
    Then the "button" named "Due" is expanded
    When the user presses "Return"
    Then the property "got" of "root" is "2026-3-15"

  Scenario: Without a date the field shows its placeholder and the calendar opens on today's month
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          DatePicker {
              x: 20; y: 20
              label: "Start"
              today: ({ year: 2026, month: 11, day: 28 })
          }
      }
      """
    When "Main.ljos" is loaded
    Then the "button" named "Start" is described as "Pick a date"
    When the user clicks the "button" "Start"
    And 300 milliseconds pass
    Then the accessibility tree has a "table" named "November 2026"
    And the "button" named "Saturday, November 28, 2026" is described as "Today"

  Scenario Outline: The field is named by the name set on it, its label, or its placeholder
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 300
          DatePicker { <given> }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "button" named "<name>"
    And the "button" named "<name>" is described as "<described>"

    Examples:
      | given                                 | name        | described   |
      | Accessible.name: "Departure"          | Departure   | Pick a date |
      | label: "Departure"                    | Departure   | Pick a date |
      | label: ""                             | Pick a date |             |

  Scenario: The calendar grows in a little as it fades in
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 30 milliseconds pass
    Then the property "scale" of "popover" is at most 0.995
    And the property "opacity" of "popover" is at most 0.99
    When 300 milliseconds pass
    Then the property "scale" of "popover" is 1
    And the property "opacity" of "popover" is 1

  Scenario: With reduced motion the calendar only fades in
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 30 milliseconds pass
    Then the property "scale" of "popover" is 1
    And the property "opacity" of "popover" is at most 0.99

  Scenario: A named theme restyles the field and the picked day
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 400
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          DatePicker {
              objectName: "picker"
              x: 20; y: 20
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "background.fill" of "picker" is "#1d232a"

  Scenario: Right to left, Left goes on a day and Right back, as the grid is drawn
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string got: ""
          DatePicker {
              objectName: "picker"
              x: 20; y: 20
              label: "Due"
              LayoutMirroring.enabled: true
              LayoutMirroring.childrenInherit: true
              date: ({ year: 2026, month: 3, day: 15 })
              onPicked: root.got = `${date.year}-${date.month}-${date.day}`
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    And the user presses "Left"
    And the user presses "Left"
    And the user presses "Right"
    And the user presses "Return"
    And 300 milliseconds pass
    Then the property "got" of "root" is "2026-3-16"

  Scenario: Right to left, Previous is at the right pointing right, and Next at the left
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          DatePicker {
              objectName: "picker"
              x: 20; y: 20
              label: "Due"
              LayoutMirroring.enabled: true
              LayoutMirroring.childrenInherit: true
              date: ({ year: 2026, month: 3, day: 15 })
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    Then the property "x" of "previous month" is 216
    And the property "x" of "next month" is 0
    And the property "name" of "previous month mark" is "chevron-right"
    And the property "name" of "next month mark" is "chevron-left"
    When the user clicks the "button" "Previous month"
    Then the accessibility tree has a "table" named "February 2026"

  Scenario: Left to right, Previous is at the left pointing left
    When "Main.ljos" is loaded
    And the user clicks the "button" "Due"
    And 300 milliseconds pass
    Then the property "x" of "previous month" is 0
    And the property "x" of "next month" is 216
    And the property "name" of "previous month mark" is "chevron-left"
    And the property "name" of "next month mark" is "chevron-right"

  Scenario: A calendar mirrored itself runs its week from the right
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      import "Ljos/Components/calendar.ts" as C

      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string got: ""
          Calendar {
              objectName: "calendar"
              LayoutMirroring.enabled: true
              selected: ({ year: 2026, month: 3, day: 15 })
              onPicked: (date: C.PlainDate) => root.got = `${date.year}-${date.month}-${date.day}`
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mirrored" of "calendar" is true
    And the property "x" of "previous month" is 216
    When the user presses the pointer at 234, 98
    And the user releases the pointer at 234, 98
    Then the property "got" of "root" is "2026-3-1"

  Rule: A using file changes how a date picker looks without an edit to it

    Scenario: A date picker takes its own colours, corners, icon and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            DatePicker {
                objectName: "picker"
                x: 20; y: 20
                date: ({ year: 2026, month: 3, day: 15 })
                ground: "#102030"
                ink: "#ff0000"
                line: "#abcdef"
                radius: 3
                boxRadius: 5
                iconName: "calendar-days"
                chosenGround: "#00ff00"
                chosenInk: "#0000ff"
                font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "background.fill" of "picker" is "#102030"
      And the property "background.border.color" of "picker" is "#abcdef"
      And the property "background.radius" of "picker" is 3
      And the property "contentItem.children.0.name" of "picker" is "calendar-days"
      And the property "contentItem.children.1.color" of "picker" is "#ff0000"
      And the property "contentItem.children.1.font.pixelSize" of "picker" is 20
      When the method "open" of "popover" is called
      And 300 milliseconds pass
      Then the property "background.fill" of "popover" is "#102030"
      And the property "background.radius" of "popover" is 5
      And the property "background.fill" of "picker-calendar-2026-3-15" is "#00ff00"
      And the property "contentItem.color" of "picker-calendar-2026-3-15" is "#0000ff"
      And the property "contentItem.font.pixelSize" of "picker-calendar-2026-3-16" is 20
      And the property "contentItem.color" of "picker-calendar-2026-3-16" is "#ff0000"
      And the property "background.radius" of "picker-calendar-2026-3-16" is 3

    Scenario: A calendar takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 400
            Calendar {
                objectName: "cal"
                selected: ({ year: 2026, month: 3, day: 15 })
                ground: "#102030"
                ink: "#ff0000"
                line: "#abcdef"
                radius: 3
                chosenGround: "#00ff00"
                chosenInk: "#0000ff"
                font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "background.fill" of "previous month" is "#102030"
      And the property "background.border.color" of "previous month" is "#abcdef"
      And the property "background.radius" of "previous month" is 3
      And the property "background.fill" of "cal-2026-3-15" is "#00ff00"
      And the property "contentItem.color" of "cal-2026-3-15" is "#0000ff"
      And the property "background.fill" of "cal-2026-3-16" is "#102030"
      And the property "contentItem.color" of "cal-2026-3-16" is "#ff0000"
      And the property "contentItem.font.pixelSize" of "cal-2026-3-16" is 20
