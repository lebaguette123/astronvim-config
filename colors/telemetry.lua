-- "telemetry": aerospace-style palette (draft)
-- Rule: syntax colors stay in the cool half of the wheel (green -> blue -> violet -> magenta).
-- Amber and red are reserved for status (warn / err), so a warning never looks like a number or a type.
require "palette_builder"("telemetry", {
  -- surfaces: slightly darker and bluer than "instrument"
  bg = "#0B1015",
  panel = "#111820",
  raised = "#18212B",
  border = "#243040",
  select = "#213245",

  -- text: cool gray body, warm off-white for emphasis (the quiet Ad Astra undertone)
  fg = "#B4BEC9",
  bright = "#E6E1D6",
  muted = "#76828F",
  dim = "#46505B",

  -- syntax
  keyword = "#84A7F0", -- blue
  control = "#A793E6", -- violet: if / else / for / while (return, await, import stay keyword blue)
  func = "#4FB9EA", -- cyan-blue
  type = "#66D1C1", -- aqua
  string = "#93CC8E", -- sage green
  number = "#D88AD8", -- magenta
  constant = "#B98FC4", -- dusty mauve
  literal = "#C9B8F5", -- lavender: true / false / null
  property = "#8FC1DD", -- ice blue
  param = "#D9DEE4", -- near-white
  special = "#A6E0C6", -- pale mint: escapes, regex
  attr = "#E595BE", -- rose: decorators, tag attributes

  -- status (the only warm colors in the palette)
  ok = "#5DB88B",
  warn = "#E3A93B",
  err = "#D4574F",
  info = "#6EA3D8",
}, {
  -- the builder has no tag groups, so markup (TSX, HTML, XAML, Svelte) is covered here
  { "#66D1C1", { "@tag", "@tag.builtin" } }, -- tag names (aqua, same as types)
  { "#76828F", { "@tag.delimiter" } }, -- < > />
  { "#E595BE", { "@tag.attribute" } },
  { "#9AA6B2", { "@lsp.typemod.variable.defaultLibrary" } },
  { "#84A7F0", { "Typedef" } }, -- attribute names
})
