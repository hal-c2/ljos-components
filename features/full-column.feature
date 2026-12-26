# Sources: Ljos/Components/FullColumn.ljos (what these are built on), docs/CONVENTIONS.md (Behaviour)
@ljos-only
Feature: The width a component takes, and the one it asks for
  A component whose parts are as wide as it is asks for a width of its own.
  Were it to ask for the width of its parts, it would ask for whatever it
  was given last, and a layout could never make it narrower again.

  Background:
    Given the files of the directory "../Ljos"

  Rule: What it asks for does not come from what it was given

    Scenario Outline: A layout stretches <component> and makes it narrower again
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 900; height: 600
            property real room: 600
            Row {
                width: root.room
                <component> { objectName: "it"; Layout.fillWidth: true; <given> }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "it" is 600
      And the property "implicitWidth" of "it" is <asks>
      When the property "room" of "root" is set to 300
      And 50 milliseconds pass
      Then the property "width" of "it" is 300
      And the property "implicitWidth" of "it" is <asks>
      And the log has no warnings

      Examples:
        | component  | asks | given                                                |
        | Accordion  | 320  | sections: [{ title: "Is it?", text: "Yes, it is." }] |
        | Calendar   | 252  | today: ({ year: 2026, month: 3, day: 15 })           |
        | FileInput  | 320  | label: "Resume"; hint: "One page"                    |
        | Input      | 280  | label: "Email"; hint: "Where we write to"            |
        | InputGroup | 280  | label: "Site"; prefix: "https://"; suffix: ".com"    |
        | MenuGroup  | 52   | text: ""                                             |
        | Select     | 280  | label: "Country"; model: ["Iceland", "Norway"]       |
        | Textarea   | 320  | label: "Message"; error: "Say something"             |

    Scenario Outline: <component> with no width given is as wide as it asks
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 900; height: 600
            <component> { objectName: "it"; <given> }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "it" is <asks>
      And the property "implicitHeight" of "it" is at least 40
      And the log has no warnings

      Examples:
        | component | asks | given                                                |
        | Accordion | 320  | sections: [{ title: "Is it?", text: "Yes, it is." }] |
        | MenuGroup | 52   | text: ""                                             |
