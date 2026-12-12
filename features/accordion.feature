# Sources: docs/DESIGN.md (Accordion), docs/design/motion.md; daisyUI's
# collapse and accordion (https://daisyui.com/components/accordion/),
# shadcn/ui's accordion (https://ui.shadcn.com/docs/components/accordion)
@ljos-only
Feature: Accordion
  An accordion shows sections under headers. A click, Return or Space on a
  header opens its section, its height growing to fit, and a second click
  closes it; one section is open at a time unless it allows many. A screen
  reader hears each header as a button that says whether it is expanded.
  With reduced motion the section is there at once and its words fade in:
  nothing slides, and the change still reads.

  Background:
    Given the files of the directory "../Ljos"
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Accordion {
              objectName: "faq"
              width: 360
              sections: [{ title: "Shipping", text: "Two to five days." },
                         { title: "Returns", text: "Within thirty days." },
                         { title: "Support", text: "Write to us any time." }]
          }
      }
      """

  Scenario: Each header reads as a button that says whether it is expanded
    When "Main.ljos" is loaded
    Then the "button" named "Shipping" is expandable
    And the "button" named "Shipping" is not expanded
    When the user clicks the "button" "Shipping"
    Then the "button" named "Shipping" is expanded
    When 400 milliseconds pass
    Then the accessibility tree has a "label" named "Two to five days."

  Scenario: Opening a section closes the one that was open
    When "Main.ljos" is loaded
    And the user clicks the "button" "Shipping"
    And the user clicks the "button" "Returns"
    Then the property "open" of "faq" is [1]
    And the "button" named "Shipping" is not expanded
    When the user clicks the "button" "Returns"
    Then the property "open" of "faq" is []

  Scenario: An accordion that allows many keeps them open
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          Accordion {
              objectName: "faq"
              width: 360
              multiple: true
              sections: [{ title: "Shipping", text: "Two to five days." },
                         { title: "Returns", text: "Within thirty days." }]
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "button" "Shipping"
    And the user clicks the "button" "Returns"
    Then the property "open" of "faq" is [0, 1]

  Scenario: The arrow keys move between headers and Return opens one
    When "Main.ljos" is loaded
    And the user presses "Tab"
    And the user presses "Down"
    And the user presses "Return"
    Then the property "open" of "faq" is [1]
    When the user presses "Up"
    And the user presses "Space"
    Then the property "open" of "faq" is [0]

  Scenario: A section's height grows over time rather than jumping
    When "Main.ljos" is loaded
    And the user clicks the "button" "Shipping"
    And 40 milliseconds pass
    Then the property "height" of "body 0" is at least 1
    And the property "height" of "body 0" is at most 30
    When 400 milliseconds pass
    Then the property "height" of "body 0" is at least 30

  Scenario: With reduced motion a section's words fade in rather than slide
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    Then the property "opening" of "faq" is 100
    When the user clicks the "button" "Shipping"
    And 10 milliseconds pass
    Then the property "opacity" of "body text 0" is at least 0.01
    And the property "opacity" of "body text 0" is at most 0.99
    When 200 milliseconds pass
    Then the property "opacity" of "body text 0" is 1

  Scenario: Without reduced motion a section takes its full time
    When "Main.ljos" is loaded
    Then the property "opening" of "faq" is 250
    And the property "closing" of "faq" is 200

  Scenario: A named theme restyles the accordion
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 400; height: 300
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Accordion { width: 300; open: [0]; sections: [{ title: "A", text: "Words" }] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "color" of "body text 0" is "#ecf9ff"

  Rule: A using file changes how an accordion looks without an edit to it

    Scenario: An accordion takes its own colours, icon and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 400; height: 300
            Accordion {
                objectName: "acc"; width: 300
                sections: [{ title: "Q", text: "A" }]
                open: [0]
                ground: "#fafafa"; ink: "#111111"; line: "#ff8800"; iconName: "plus"
                font.weight: Font.Bold
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.background.fill" of "section 0" is "#fafafa"
      And the property "children.0.contentItem.children.0.color" of "section 0" is "#111111"
      And the property "children.0.contentItem.children.0.font.weight" of "section 0" is 700
      And the property "children.0.contentItem.children.1.name" of "section 0" is "plus"
      And the property "color" of "body text 0" is "#111111"
      And the property "children.2.fill" of "section 0" is "#ff8800"
