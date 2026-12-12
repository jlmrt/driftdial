.pragma library

function singleLineText(value, limit) {
  return String(value || "").replace(/[\r\n\t]+/g, " ").slice(0, limit)
}

function safeTooltipText(value) {
  return singleLineText(value, 160).replace(/</g, "‹").replace(/>/g, "›")
}
