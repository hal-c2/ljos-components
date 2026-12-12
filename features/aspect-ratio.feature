# Sources: docs/DESIGN.md (Aspect ratio); shadcn/ui's aspect-ratio (https://ui.shadcn.com/docs/components/aspect-ratio)
@ljos-only
Feature: Aspect ratio
  Something kept to a shape: its height follows its width at a ratio, width
  over height, as the layout gives it more or less room, and what is in it
  fills it, cut at its corners when they are round. Nothing moves and nothing is coloured, so there is no reduced
  motion or theme to change it.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: The height follows the width at the ratio
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property real wide: 320
          AspectRatio { objectName: "video"; width: root.wide; ratio: 16 / 9 }
          AspectRatio { objectName: "photo"; width: root.wide; ratio: 4 / 3 }
          AspectRatio { objectName: "square"; width: 120 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "video" is 180
    And the property "height" of "photo" is 240
    And the property "height" of "square" is 120
    When the property "wide" of "root" is set to 160
    Then the property "height" of "video" is 90
    And the property "height" of "photo" is 120

  Scenario: What is in it fills it, at its shape
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          AspectRatio {
              width: 200
              ratio: 2
              Rectangle { objectName: "picture"; anchors.fill: parent; fill: "#ff0000" }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the property "width" of "picture" is 200
    And the property "height" of "picture" is 100
    And the pixel at 100, 50 of the window is "#ff0000"
    And the pixel at 100, 150 of the window is not "#ff0000"

  Scenario: In a column it keeps its shape as the column narrows
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Layout
      import Ljos.Components
      Column {
          id: column
          objectName: "column"
          width: 300
          AspectRatio { objectName: "a"; width: column.width; ratio: 3 }
          AspectRatio { objectName: "b"; width: column.width; ratio: 1.5 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "a" is 100
    And the property "height" of "b" is 200
    And the property "height" of "column" is 300
    When the property "width" of "column" is set to 150
    Then the property "height" of "column" is 150

  Scenario: Round corners cut what is in it, which still takes the pointer
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          id: root
          objectName: "root"
          width: 400; height: 400
          property int pressed: 0
          AspectRatio {
              width: 200
              ratio: 2
              radius: 40
              Rectangle { anchors.fill: parent; fill: "#ff0000" }
              Button { x: 70; y: 30; width: 60; height: 40; text: "Play"; onClicked: root.pressed += 1 }
          }
      }
      """
    When "Main.ljos" is loaded
    Then the pixel at 20, 50 of the window is "#ff0000"
    And the pixel at 2, 2 of the window is not "#ff0000"
    And the pixel at 197, 97 of the window is not "#ff0000"
    When the user presses the pointer at 100, 50
    And the user releases the pointer at 100, 50
    Then the property "pressed" of "root" is 1

  Scenario: A ratio of nothing is a square, never an endless height
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 400; height: 400
          AspectRatio { objectName: "none"; width: 100; ratio: 0 }
          AspectRatio { objectName: "less"; width: 100; ratio: -2 }
      }
      """
    When "Main.ljos" is loaded
    Then the property "height" of "none" is 100
    And the property "height" of "less" is 100
