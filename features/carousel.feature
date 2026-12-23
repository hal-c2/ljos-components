# Sources: docs/DESIGN.md (Carousel); daisyUI's carousel
# (https://daisyui.com/components/carousel/), shadcn/ui's carousel
# (https://ui.shadcn.com/docs/components/carousel)
@ljos-only
Feature: Carousel
  A carousel shows its slides one at a time. Its arrows, its dots, a swipe
  or the arrow keys go along them; a screen reader reads which slide of how
  many is shown. It slides to the next one; with reduced motion it is on
  it at once and the slide fades in. Given an interval it goes on by
  itself, but not while the pointer is over it, and not under reduced
  motion.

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
          property string pick: ""
          property Binding theme: Binding { target: Look; property: "theme"; value: root.pick }
          Carousel {
              objectName: "c"
              x: 50; y: 50
              width: 300; height: 200
              label: "Featured"
              Rectangle { fill: "#ff0000" }
              Rectangle { fill: "#00ff00" }
              Rectangle { fill: "#0000ff" }
          }
      }
      """

  Scenario: A screen reader reads which slide is shown, and the dots say which
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Featured"
    And the "group" named "Featured" is described as "Slide 1 of 3"
    And the "button" named "Next slide" is inside the "group" named "Featured"
    And the "button" named "Slide 1" is checked
    And the "button" named "Slide 2" is not checked

  Scenario: The arrows and the dots go along the slides, and stop at the ends
    When "Main.ljos" is loaded
    And the user clicks the "button" "Next slide"
    Then the property "currentIndex" of "c" is 1
    And the "group" named "Featured" is described as "Slide 2 of 3"
    And the "button" named "Slide 2" is checked
    When the user clicks the "button" "Slide 3"
    Then the property "currentIndex" of "c" is 2
    And the property "canGoOn" of "c" is false
    When the user clicks the "button" "Previous slide"
    Then the property "currentIndex" of "c" is 1

  Scenario: Its round corners cut the slides, which still take the pointer
    When "Main.ljos" is loaded
    Then the pixel at 200, 150 of the window is "#ff0000"
    And the pixel at 51, 51 of the window is not "#ff0000"
    And the pixel at 348, 248 of the window is not "#ff0000"
    When the user clicks the "button" "Next slide"
    Then the property "currentIndex" of "c" is 1

  Scenario: The arrow keys go along the slides once it has the focus
    When "Main.ljos" is loaded
    And the user presses "Tab"
    Then the property "activeFocus" of "c" is true
    When the user presses "Right"
    And the user presses "Right"
    And the user presses "Right"
    Then the property "currentIndex" of "c" is 2
    When the user presses "Left"
    Then the property "currentIndex" of "c" is 1

  Scenario: A carousel that loops comes back to the first slide
    When "Main.ljos" is loaded
    And the property "loop" of "c" is set to true
    And the property "currentIndex" of "c" is set to 2
    And 600 milliseconds pass
    Then the property "canGoOn" of "c" is true
    When the user clicks the "button" "Next slide"
    Then the property "currentIndex" of "c" is 0

  Scenario: It slides to the next slide
    When "Main.ljos" is loaded
    And the user clicks the "button" "Next slide"
    And 40 milliseconds pass
    Then the pixel at 120, 90 of the window is within 8 of "#ff0000"
    And the property "slidesOpacity" of "c" is 1
    When 600 milliseconds pass
    Then the pixel at 120, 90 of the window is within 8 of "#00ff00"

  Scenario: With reduced motion it is on the next slide at once, and the slide fades in
    When "Main.ljos" is loaded
    And the application sets the system setting "reduced motion" to true
    And the user clicks the "button" "Next slide"
    And 40 milliseconds pass
    Then the pixel at 120, 90 of the window is not "#ff0000"
    And the property "slidesOpacity" of "c" is at most 0.95
    When 600 milliseconds pass
    Then the property "slidesOpacity" of "c" is 1
    And the pixel at 120, 90 of the window is within 8 of "#00ff00"

  Scenario: Given an interval it goes on by itself, but not under the pointer
    When "Main.ljos" is loaded
    And the user moves the pointer to 5, 5
    And the property "interval" of "c" is set to 300
    And 450 milliseconds pass
    Then the property "currentIndex" of "c" is 1
    When the user moves the pointer to 200, 150
    And 700 milliseconds pass
    Then the property "playing" of "c" is false
    And the property "currentIndex" of "c" is 1

  Scenario: With reduced motion it does not go on by itself
    When "Main.ljos" is loaded
    And the application sets the system setting "reduced motion" to true
    And the property "interval" of "c" is set to 300
    And 700 milliseconds pass
    Then the property "playing" of "c" is false
    And the property "currentIndex" of "c" is 0

  Scenario: A named theme restyles its arrows
    When "Main.ljos" is loaded
    And the property "pick" of "root" is set to "dark"
    And 50 milliseconds pass
    Then the property "ground" of "c-next" is "#191e24"

  Rule: A using file changes how a carousel looks without an edit to it

    Scenario: A carousel takes its own colours and corners
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        import Ljos.Controls as C
        Item {
            width: 600; height: 400
            Carousel {
                id: c
                objectName: "c"; width: 480; height: 270
                ground: "#101820"; radius: 0; dotsGround: "#ff0000"; dotsInk: "#00ff00"
                previousButton.color: "primary"
                Rectangle { fill: "#333333" }
                Rectangle { fill: "#666666" }
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "background.fill" of "c" is "#101820"
      And the property "background.radius" of "c" is 0
      And the property "color" of "c-previous" is "primary"
      And the property "contentItem.children.0.fill" of "c-dot-1" is "#00ff00"
      And the property "parent.parent.fill" of "c-dot-1" is "#ff0000"

    Scenario: A carousel draws its dots as told
      Given the file "Own.ljos":
        """
        import Ljos.Ui
        import Ljos.Core
        import Ljos.Components
        import Ljos.Controls as C
        Item {
            width: 600; height: 400
            Carousel {
                id: d
                objectName: "d"; y: 280; width: 480; height: 100
                delegate: Component {
                    C.AbstractButton {
                        required property int index
                        objectName: "own-dot-" + index
                        text: "Go to " + (index + 1)
                        width: 20; height: 20
                        onClicked: d.currentIndex = index
                    }
                }
                Rectangle { fill: "#333333" }
                Rectangle { fill: "#666666" }
            }
        }
        """
      When "Own.ljos" is loaded
      Then the property "text" of "own-dot-1" is "Go to 2"
      And the property "parent.parent.height" of "own-dot-1" is 20
