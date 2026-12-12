# Sources: docs/DESIGN.md (Separator, Kbd); daisyUI's divider (https://daisyui.com/components/divider/)
# and kbd (https://daisyui.com/components/kbd/), shadcn/ui's separator
# (https://ui.shadcn.com/docs/components/separator) and kbd (https://ui.shadcn.com/docs/components/kbd)
@ljos-only
Feature: Separator and Kbd
  A separator is a line across or down, plain, coloured or with a word in
  its middle; by itself it is only drawn, and a screen reader reads one
  that is not decorative as a separator. A key cap reads its key, and a
  chord its keys joined by "+". Neither moves, so reduced motion leaves
  them as they are. A named theme colours both.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: A decorative separator is not read; one that is not is a separator
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Separator { width: 300; text: "Plain" }
          Separator { y: 40; width: 300; text: "or"; decorative: false }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has no "separator" named "Plain"
    And the accessibility tree has a "separator" named "or"

  Scenario: The word sits in the line's middle, the line on either side
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Separator { objectName: "s"; width: 300; text: "or" }
          Separator { objectName: "down"; vertical: true; height: 80 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "worded" of "s" is true
    And the property "width" of "line-0" is at least 120
    And the property "width" of "line-1" is at least 120
    And the property "height" of "down" is 80
    And the property "width" of "down" is 1

  Scenario: A key and a chord are read as text
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Kbd { text: "Esc" }
          Kbd { objectName: "chord"; y: 40; keys: ["Ctrl", "K"]; size: "sm" }
      }
      """
    When "Main.ljos" is loaded
    Then the accessibility tree has a "label" named "Esc"
    And the accessibility tree has a "label" named "Ctrl+K"
    And the property "height" of "chord-1" is 20

  Scenario: With reduced motion nothing of theirs changes
    Given the system setting "reduced motion" is true
    And the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Separator { objectName: "s"; width: 300; text: "or" }
          Kbd { objectName: "k"; y: 40; text: "Esc" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "line-0" is at least 120
    And the property "height" of "k" is 24

  Scenario: A named theme colours the line and the cap
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Core
      import Ljos.Components
      Item {
          width: 300; height: 200
          property Binding pick: Binding { target: Look; property: "theme"; value: "dark" }
          Separator { objectName: "s"; width: 300; color: "primary" }
          Kbd { objectName: "k"; y: 40; text: "Esc" }
      }
      """
    When "Main.ljos" is loaded
    Then the property "line" of "s" is "#605dff"
    And the property "fill" of "k-0" is "#191e24"

  Rule: A using file changes how a separator or a key looks without an edit to it

    Scenario: A separator takes its own line, thickness, ink and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Separator {
                objectName: "s"; width: 300; text: "or"
                line: "#ff0000"; ink: "#00ff00"; thickness: 3; font.pixelSize: 20
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "children.0.fill" of "s" is "#ff0000"
      And the property "children.0.height" of "s" is 3
      And the property "children.1.color" of "s" is "#00ff00"
      And the property "children.1.font.pixelSize" of "s" is 20

    Scenario: A key takes its own colours, corners and type
      Given the file "Main.ljos":
        """
        import Ljos.Ui
        import Ljos.Components
        Item {
            width: 300; height: 200
            Kbd {
                objectName: "k"; text: "Esc"
                ground: "#222222"; ink: "#eeeeee"; line: "#ff8800"; radius: 2
                font.family: "serif"; font.pixelSize: 18
            }
        }
        """
      When "Main.ljos" is loaded
      Then the property "fill" of "k-0" is "#222222"
      And the property "border.color" of "k-0" is "#ff8800"
      And the property "children.0.fill" of "k-0" is "#ff8800"
      And the property "radius" of "k-0" is 2
      And the property "children.1.color" of "k-0" is "#eeeeee"
      And the property "children.1.font.family" of "k-0" is "serif"
      And the property "children.1.font.pixelSize" of "k-0" is 18
