# Sources: docs/DESIGN.md (Radio group); daisyUI's radio (https://daisyui.com/components/radio/),
# shadcn/ui's radio group (https://ui.shadcn.com/docs/components/radio-group)
@ljos-only
Feature: Radio group
  A radio group chooses one of a list under a label that names it. A click
  or Space chooses a radio and lets go of the one before, a screen reader
  reads the group and which radio is chosen, and a named theme restyles
  it. A dot grows in; with reduced motion it fades in at its full size.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A group is named by its label and holds its radios
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "group" named "Billing"
    And the "radiobutton" named "Monthly" is inside the "group" named "Billing"
    And the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: A click chooses a radio and lets go of the one before
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          objectName: "root"
          property int chosen: -1
          RadioGroup {
              objectName: "billing"
              width: 200
              label: "Billing"
              model: ["Monthly", "Yearly"]
              currentIndex: 0
              onActivated: (index: int) => parent.chosen = index
          }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    Then the property "currentIndex" of "billing" is 1
    And the property "currentText" of "billing" is "Yearly"
    And the property "chosen" of "root" is 1
    And the "radiobutton" named "Yearly" is checked
    And the "radiobutton" named "Monthly" is not checked

  Scenario: Setting the index moves the choice, after a click too
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 300
          RadioGroup { objectName: "billing"; width: 200; label: "Billing"; model: ["Monthly", "Yearly"]; currentIndex: 0 }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And the property "currentIndex" of "billing" is set to 0
    Then the "radiobutton" named "Monthly" is checked
    And the "radiobutton" named "Yearly" is not checked

  Scenario: Space chooses the focused radio
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly"; focus: true }
      }
      """
    When "Main.ljos" is loaded
    And the user presses "Space"
    Then the property "checked" of "yearly" is true

  Scenario: The dot grows in
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 50 milliseconds pass
    Then the property "dotScale" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotScale" of "yearly" is 1

  Scenario: With reduced motion the dot fades in at its full size
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Radio { objectName: "yearly"; text: "Yearly" }
      }
      """
    When the application sets the system setting "reduced motion" to true
    And "Main.ljos" is loaded
    And the user clicks the "radiobutton" "Yearly"
    And 40 milliseconds pass
    Then the property "dotScale" of "yearly" is 1
    And the property "dotOpacity" of "yearly" is at least 0.05
    And the property "dotOpacity" of "yearly" is at most 0.95
    When 300 milliseconds pass
    Then the property "dotOpacity" of "yearly" is 1

  Scenario: Side by side with no width given, the choices are one line
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; label: "Size"; model: ["Small", "Medium", "Extra large"]; horizontal: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "children.0.children.1.children.1.y" of "size" is 0
    And the property "children.0.children.1.children.2.y" of "size" is 0
    And the property "children.0.children.1.children.2.x" of "size" is at least 120
    And the property "width" of "size" is at least 200

  Scenario: Side by side, the choices wrap where the width given is too small
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; width: 130; label: "Size"; model: ["Small", "Medium", "Extra large"]; horizontal: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "size" is 130
    And the property "children.0.children.1.children.2.x" of "size" is 0
    And the property "children.0.children.1.children.2.y" of "size" is at least 20

  Scenario: One under another with no width given, the choices are as wide as the widest
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 600; height: 300
          RadioGroup { objectName: "size"; model: ["S", "Extra large"] }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "size" is at least 80
    And the property "children.0.children.1.children.1.y" of "size" is at least 20

  Rule: A group with no width given is as wide as the choices it places

    # Two choices of an app's own, 16 apart side by side: `placed` is how
    # wide each one is drawn, `group` how wide the group is around them.
    Scenario Outline: Choices of an app's own, <asks> wide by themselves, that say `width: <width>`, horizontal <horizontal>
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 300
            RadioGroup {
                id: sizes
                objectName: "sizes"; model: ["S", "M"]; horizontal: <horizontal>
                delegate: Rectangle { implicitWidth: <asks>; implicitHeight: 20; width: <width> }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is <group>
      And the property "children.0.children.1.children.0.width" of "sizes" is <placed>
      And the property "children.0.children.1.children.1.x" of "sizes" is <x>
      And the property "children.0.children.1.children.1.y" of "sizes" is <y>
      And the log has no warnings

      Examples: A width of its own is the one that counts, larger or smaller
        | horizontal | asks | width | group | placed | x   | y  |
        | true       | 20   | 90    | 196   | 90     | 106 | 0  |
        | true       | 90   | 20    | 56    | 20     | 36  | 0  |
        | true       | 0    | 90    | 196   | 90     | 106 | 0  |
        | false      | 20   | 90    | 90    | 90     | 0   | 20 |
        | false      | 90   | 20    | 20    | 20     | 0   | 20 |
        | false      | 0    | 90    | 90    | 90     | 0   | 20 |

      Examples: A width taken from the group is no answer, so what the choice asks for counts
        | horizontal | asks | width                       | group | placed | x | y  |
        | false      | 40   | parent.width                | 40    | 40     | 0 | 20 |
        | false      | 40   | sizes.width                 | 40    | 40     | 0 | 20 |
        | false      | 40   | Math.min(240, parent.width) | 40    | 40     | 0 | 20 |
        | false      | 40   | sizes.width / 2             | 40    | 20     | 0 | 20 |
        | true       | 40   | parent.width                | 96    | 96     | 0 | 36 |
        | true       | 40   | sizes.width                 | 96    | 96     | 0 | 36 |

    Scenario Outline: The group follows a choice whose width changes, horizontal <horizontal>
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            objectName: "root"
            width: 600; height: 300
            property real wide: 90
            RadioGroup {
                objectName: "sizes"; model: ["S", "M"]; horizontal: <horizontal>
                delegate: Rectangle { implicitWidth: 20; implicitHeight: 20; width: root.wide }
            }
            id: root
        }
        """
      When "Main.ljos" is loaded
      And the property "wide" of "root" is set to 50
      Then the property "width" of "sizes" is <narrow>
      When the property "wide" of "root" is set to 120
      Then the property "width" of "sizes" is <wide>
      And the log has no warnings

      Examples:
        | horizontal | narrow | wide |
        | true       | 116    | 256  |
        | false      | 50     | 120  |

    Scenario: Choices that fill the group only one under another are measured again when it turns
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 300
            RadioGroup {
                id: sizes
                objectName: "sizes"; model: ["S", "M"]; horizontal: true
                delegate: Rectangle { implicitWidth: 40; implicitHeight: 20; width: sizes.horizontal ? 90 : sizes.width }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is 196
      When the property "horizontal" of "sizes" is set to false
      Then the property "width" of "sizes" is 40
      When the property "horizontal" of "sizes" is set to true
      Then the property "width" of "sizes" is 196
      And the log has no warnings

    Scenario Outline: A hidden choice takes no room, horizontal <horizontal>
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            objectName: "root"
            id: root
            width: 600; height: 300
            property bool all: false
            RadioGroup {
                objectName: "sizes"; model: ["40", "200"]; horizontal: <horizontal>
                delegate: Rectangle {
                    required property string modelData
                    required property int index
                    implicitWidth: Number(modelData); implicitHeight: 20
                    visible: index === 0 || root.all
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is 40
      When the property "all" of "root" is set to true
      Then the property "width" of "sizes" is <all>
      And the log has no warnings

      Examples:
        | horizontal | all |
        | true       | 256 |
        | false      | 200 |

    Scenario Outline: A layout stretches the group and makes it narrower again, horizontal <horizontal>
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Item {
            id: root
            objectName: "root"
            width: 900; height: 300
            property real room: 600
            property int count: 2
            Row {
                width: root.room
                RadioGroup {
                    objectName: "sizes"; Layout.fillWidth: true; model: ["S", "M", "L"].slice(0, root.count); horizontal: <horizontal>
                    delegate: Rectangle { implicitWidth: 20; implicitHeight: 20; width: <width> }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is 600
      And the property "implicitWidth" of "sizes" is <asks>
      When the property "room" of "root" is set to 300
      And 50 milliseconds pass
      Then the property "width" of "sizes" is 300
      When the property "count" of "root" is set to 3
      And 50 milliseconds pass
      Then the property "implicitWidth" of "sizes" is <more>
      And the property "width" of "sizes" is 300
      And the log has no warnings

      Examples:
        | horizontal | width                       | asks | more |
        | true       | 90                          | 196  | 302  |
        | false      | 90                          | 90   | 90   |
        | false      | parent.width                | 20   | 20   |
        | false      | Math.min(240, parent.width) | 20   | 20   |

    Scenario: A label wider than the choices is on one line
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 300
            RadioGroup { objectName: "sizes"; label: "How large the parcel is"; model: ["S"] }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is at least 120
      And the property "width" of "sizes" is at most 250
      And the property "children.0.children.0.lineCount" of "sizes" is 1

    Scenario Outline: A hint wider than the choices is on one line up to 320 wide, then wraps: <lines>
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 900; height: 300
            RadioGroup { objectName: "sizes"; model: ["S"]; <part>: "<text>" }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is at least <least>
      And the property "width" of "sizes" is at most <most>
      And the property "children.0.children.2.lineCount" of "sizes" is <lines>

      Examples:
        | part  | text                                                                  | least | most | lines |
        | hint  | Measured along its longest side                                       | 150   | 319  | 1     |
        | hint  | Measured along its longest side, with the wrapping and the straps on it | 320   | 320  | 2     |
        | error | Measure it along its longest side, with the wrapping and the straps on | 320   | 320  | 2     |

    Scenario: Choices that ask for nothing and fill the group are as wide as its label
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 300
            RadioGroup {
                id: sizes
                objectName: "sizes"; label: "How large the parcel is"; model: ["S", "M"]
                delegate: Item { implicitHeight: 20; width: sizes.width }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is at least 120
      And the property "width" of "sizes" is at most 250
      And the property "children.0.children.1.children.0.width" of "sizes" is at least 120
      When the property "label" of "sizes" is set to "Size"
      Then the property "width" of "sizes" is at most 60
      And the log has no warnings

    Scenario: A group in a hidden panel is as wide as it will be shown
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 600; height: 300
            Item {
                visible: false
                RadioGroup {
                    objectName: "sizes"; model: ["S", "M"]; horizontal: true
                    delegate: Rectangle { implicitWidth: 20; implicitHeight: 20; width: 90 }
                }
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "width" of "sizes" is 196

  Scenario: A named theme restyles the radio
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Radio { objectName: "yearly"; text: "Yearly"; color: "error"; checked: true }
      }
      """
    When "Main.ljos" is loaded
    Then the property "mark" of "yearly" is "#ff627d"

  Rule: A using file changes how a radio looks without an edit to it

    Scenario: A radio takes its own colours and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Layout
        import Ljos.Components
        Column {
            width: 300; height: 200
            Radio {
                objectName: "off"; text: "Off"
                ground: "#fff8e7"; line: "#123456"; ink: "#0e7c66"; font.pixelSize: 18
            }
            Radio { objectName: "on"; text: "On"; checked: true; mark: "#0e7c66" }
        }
        """
      When "Main.ljos" is loaded
      And 300 milliseconds pass
      Then the property "indicator.fill" of "off" is "#fff8e7"
      And the property "indicator.border.color" of "off" is "#123456"
      And the property "contentItem.color" of "off" is "#0e7c66"
      And the property "contentItem.font.pixelSize" of "off" is 18
      And the property "indicator.border.color" of "on" is "#0e7c66"
      And the property "indicator.children.0.fill" of "on" is "#0e7c66"

    Scenario: A group's choices are drawn by the app's own delegate
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            RadioGroup {
                objectName: "plan"; width: 300; label: "Plan"; model: ["Monthly", "Yearly"]; currentIndex: 1
                font.pixelSize: 18
                delegate: Text {
                    required property string modelData
                    required property int index
                    property bool chosen: false
                    text: (chosen ? "* " : "") + modelData
                }
            }
            RadioGroup { objectName: "sized"; width: 300; model: ["A"]; font.pixelSize: 18 }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.children.1.children.1.text" of "plan" is "* Yearly"
      And the property "children.0.children.1.children.0.text" of "plan" is "Monthly"
      And the property "children.0.children.1.children.0.font.pixelSize" of "sized" is 18
