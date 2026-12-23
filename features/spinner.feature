# Sources: docs/DESIGN.md (Spinner); daisyUI's loading (https://daisyui.com/components/loading/)
@ljos-only
Feature: Spinner
  A spinner says something is under way, and may say so for hours. It
  turns in steps, ten a second, and draws only when it takes one. Every
  spinner takes its steps from one clock, so a page of them wakes the
  application as often as one does. The clock stands while no spinner
  turns: when each is stopped, hidden or gone, while the application is
  not the one in use, and with reduced motion, where the mark is still.

  Background:
    Given the files of the directory "../Ljos"

  Rule: A spinner takes ten steps a second

    Background:
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            id: root; objectName: "root"
            width: 300; height: 200
            property bool busy: true
            property bool shown: true
            property bool kept: true
            Item {
                visible: root.shown
                Spinner { objectName: "spinner"; running: root.busy }
            }
            Loader { active: root.kept; component: Spinner {} }
        }
        """
      When "Main.ljos" is loaded

    Scenario: Two spinners wake the application ten times a second, not once a frame
      When the application's wakes are counted
      And 2 seconds pass
      Then the application woke at most 20 times since its wakes were counted
      And the property "turning" of "spinner" is true

    Scenario: A step is a twelfth of a turn
      When 350 milliseconds pass
      Then the property "children.0.rotation" of "spinner" is 90
      When 1200 milliseconds pass
      Then the property "children.0.rotation" of "spinner" is 90

    Scenario: The clock stands once every spinner is stopped or gone
      When the property "busy" of "root" is set to false
      And 1 second passes
      Then the property "turning" of "spinner" is false
      And the property "children.0.rotation" of "spinner" is 0
      When the property "kept" of "root" is set to false
      And 1 second passes
      Then the application has nothing scheduled

    Scenario: A spinner in something hidden does not turn, though it is told to run
      When the property "kept" of "root" is set to false
      And the property "shown" of "root" is set to false
      And 1 second passes
      Then the property "running" of "spinner" is true
      And the property "turning" of "spinner" is false
      And the application has nothing scheduled
      When the property "shown" of "root" is set to true
      Then the property "turning" of "spinner" is true

    Scenario: A spinner stands while the application is not the one in use
      When the system says the application is "inactive"
      And 1 second passes
      Then the property "turning" of "spinner" is false
      And the application has nothing scheduled
      When the system says the application is "active"
      Then the property "turning" of "spinner" is true

    Scenario: With reduced motion the mark is still
      When the application sets the system setting "reduced motion" to true
      And 1 second passes
      Then the property "turning" of "spinner" is false
      And the property "children.0.rotation" of "spinner" is 0
      And the property "children.0.opacity" of "spinner" is 1
      And the application has nothing scheduled
      And the accessibility tree has a "progressindicator" named "Loading"

  Rule: A spinner may turn in fewer steps

    Scenario: Eight steps a turn are an eighth of a turn each
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Spinner { objectName: "spinner"; steps: 8 }
        }
        """
      When "Main.ljos" is loaded
      And 250 milliseconds pass
      Then the property "children.0.rotation" of "spinner" is 90
      And the log has no warnings
