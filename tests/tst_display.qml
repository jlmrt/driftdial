import QtTest
import "../DisplayText.js" as DisplayText

TestCase {
  name: "DisplayText"

  function test_untrustedLabels() {
    var markup = '<img src="https://example.invalid/track">'
    compare(DisplayText.singleLineText(markup, 160), markup)
    compare(DisplayText.safeTooltipText(markup), '‹img src="https://example.invalid/track"›')
    compare(DisplayText.safeTooltipText("A\r\nB\tC"), "A B C")
    compare(DisplayText.safeTooltipText("a".repeat(200)).length, 160)
    compare(DisplayText.safeTooltipText(null), "")
  }
}
