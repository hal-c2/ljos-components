# Sources: docs/DESIGN.md (Scroll area); shadcn/ui's scroll area
# (https://ui.shadcn.com/docs/components/scroll-area)
@ljos-only
Feature: Scroll area
  A scroll area scrolls what is put in it, by the wheel, a drag or a
  screen reader's request, with thin bars drawn in the theme. Its bars
  show while the pointer is over it or it is scrolled, or only while it is
  scrolled, or always; they fade in, and out a while after. A fade moves
  nothing, so reduced motion keeps it.

  Background:
    Given the files of the directory "../components"
    And the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Core
      import "components"

      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          ScrollArea {
              objectName: "a"
              x: 50; y: 50
              width: 200; height: 100
              label: "Notes"
              Rectangle { implicitWidth: 200; implicitHeight: 300; fill: "#ffffff" }
          }
      }
      """

  Scenario: A screen reader reads it as a scroll view, and its requests scroll it
    When "Main.qml" is loaded
    Then the object "a" is exposed as a "scrollview" named "Notes"
    When an assistive technology asks the "scrollview" named "Notes" to scroll down a page
    Then the property "contentItem.contentY" of "a" is 100
    And the property "ScrollBar.vertical.position" of "a" is within 0.0001 of 0.3333

  Scenario: The wheel scrolls it and shows its bar
    When "Main.qml" is loaded
    And the user turns the wheel 1 notch down at 150, 100
    And 400 milliseconds pass
    Then the property "contentItem.contentY" of "a" is 72
    And the property "verticalBarOpacity" of "a" is 1

  Scenario: Its bar fades in under the pointer, and out a while after it leaves
    When "Main.qml" is loaded
    Then the property "verticalBarOpacity" of "a" is 0
    When the user moves the pointer to 150, 100
    And 400 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is 1
    When the user moves the pointer to 350, 350
    And 300 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is 1
    When 1 second passes
    Then the property "verticalBarOpacity" of "a" is 0

  Scenario: With reduced motion its bar still fades in
    When "Main.qml" is loaded
    And the application sets the system setting "reduced motion" to true
    And the user moves the pointer to 150, 100
    And 20 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is at most 0.95
    When 400 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is 1

  Scenario: Bars that show only while it is scrolled stay hidden under the pointer
    When "Main.qml" is loaded
    And the property "showing" of "a" is set to "scroll"
    And the user moves the pointer to 150, 100
    And 400 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is 0

  Scenario: Bars that show always show, but not where what it holds fits
    When "Main.qml" is loaded
    And the property "showing" of "a" is set to "always"
    And 400 milliseconds pass
    Then the property "verticalBarOpacity" of "a" is 1
    And the property "horizontalBarOpacity" of "a" is 0

  Scenario: A named theme restyles its bars
    When "Main.qml" is loaded
    Then the property "thumbFill" of "a-vertical" is not "#666e75"
    When the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "thumbFill" of "a-vertical" is "#666e75"
