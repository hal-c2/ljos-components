# Sources: docs/DESIGN.md (Aspect ratio); shadcn/ui's aspect-ratio (https://ui.shadcn.com/docs/components/aspect-ratio)
@ljos-only
Feature: Aspect ratio
  Something kept to a shape: its height follows its width at a ratio, width
  over height, as the layout gives it more or less room, and what is in it
  fills it. Nothing moves and nothing is coloured, so there is no reduced
  motion or theme to change it.

  Background:
    Given the files of the directory "../components"

  Scenario: The height follows the width at the ratio
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import "components"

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
    When "Main.qml" is loaded
    Then the property "height" of "video" is 180
    And the property "height" of "photo" is 240
    And the property "height" of "square" is 120
    When the property "wide" of "root" is set to 160
    Then the property "height" of "video" is 90
    And the property "height" of "photo" is 120

  Scenario: What is in it fills it, at its shape
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import "components"

      Item {
          width: 400; height: 400
          AspectRatio {
              width: 200
              ratio: 2
              Rectangle { objectName: "picture"; anchors.fill: parent; fill: "#ff0000" }
          }
      }
      """
    When "Main.qml" is loaded
    Then the property "width" of "picture" is 200
    And the property "height" of "picture" is 100
    And the pixel at 100, 50 of the window is "#ff0000"
    And the pixel at 100, 150 of the window is not "#ff0000"

  Scenario: In a column it keeps its shape as the column narrows
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import Ljos.Layout
      import "components"

      Column {
          id: column
          objectName: "column"
          width: 300
          AspectRatio { objectName: "a"; width: column.width; ratio: 3 }
          AspectRatio { objectName: "b"; width: column.width; ratio: 1.5 }
      }
      """
    When "Main.qml" is loaded
    Then the property "height" of "a" is 100
    And the property "height" of "b" is 200
    And the property "height" of "column" is 300
    When the property "width" of "column" is set to 150
    Then the property "height" of "column" is 150

  Scenario: A ratio of nothing is a square, never an endless height
    Given the file "Main.qml":
      """
      import Ljos.Ui
      import "components"

      Item {
          width: 400; height: 400
          AspectRatio { objectName: "none"; width: 100; ratio: 0 }
          AspectRatio { objectName: "less"; width: 100; ratio: -2 }
      }
      """
    When "Main.qml" is loaded
    Then the property "height" of "none" is 100
    And the property "height" of "less" is 100
