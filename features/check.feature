# Sources: docs/CONVENTIONS.md (`ljos check` must be clean); ljos-ui's
# docs/book (`ljos check`), which is what an app runs before it ships
@ljos-only
Feature: An app that takes the components checks clean
  An app keeps these components in its own directory and imports them, so
  what `ljos check` finds in them it finds in the app: an error here stops
  the app's build. None of them has one.

  Background:
    Given the files of the directory "../Ljos"

  Scenario: The components add no error to an app's check
    Given the file "Main.ljos":
      """
      import Ljos.Ui
      import Ljos.Components
      Item {
          width: 300; height: 200
          Avatar { name: "Ada Lovelace" }
          Rating { y: 100; label: "Your rating"; value: 3 }
      }
      """
    When the author runs "ljos check ."
    Then the command exits with status 0
