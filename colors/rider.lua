require "palette_builder"("rider", {

  bg = "#191A1C",
  panel = "#1F2023",
  raised = "#27282B",
  border = "#33353A",
  select = "#2E436E",
  fg = "#D0D0D0",
  bright = "#DFE1E5",
  muted = "#7A7E85",
  dim = "#4E5157",

  keyword = "#6C95EB",
  control = "#6C95EB",
  func = "#39CC9B",
  type = "#C191FF",
  string = "#C9A26D",
  number = "#ED94C0",
  constant = "#66C3CC",
  literal = "#6C95EB",
  property = "#66C3CC",
  param = "#BDBDBD",
  special = "#D0D0D0",
  attr = "#C191FF",

  ok = "#6AAB73",
  warn = "#F2C55C",
  err = "#F75464",
  info = "#56A8F5",

}, {

  -- Parameters
  {
    "#BDBDBD",
    {
      "@variable.parameter",
      "@parameter",
      "@lsp.type.parameter",
    },
  },

  -- Comments
  {
    "#85C46C",
    {
      "Comment",
      "@comment",
      "@comment.documentation",
    },
  },

  -- Structs / enums
  {
    "#E1BFFF",
    {
      "@lsp.type.enum",
      "@lsp.type.struct",
    },
  },

  -- Namespaces / modules
  {
    "#C191FF",
    {
      "@module",
      "@lsp.type.namespace",
    },
  },

  -- Fields
  {
    "#66C3CC",
    {
      "@lsp.type.field",
      "@lsp.type.field.cs",
    },
  },

  -- Events
  {
    "#ED94C0",
    {
      "@lsp.type.event",
      "@lsp.type.event.cs",
    },
  },

  -- Constants
  {
    "#66C3CC",
    {
      "Constant",
      "@constant",
      "@constant.macro",
      "@lsp.type.constant",
      "@lsp.type.constant.cs",
      "@lsp.type.enumMember",
      "@lsp.typemod.constant.static",
      "@lsp.typemod.constant.static.cs",
    },
    {
      bold = true,
    },
  },

})