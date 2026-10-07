require "palette_builder"("rustrover", {
  -- chrome is derived from the 191A1C editor background, not read from the IDE
  bg = "#191A1C",
  panel = "#1F2023",
  raised = "#27282B",
  border = "#33353A",
  select = "#2E436E",
  fg = "#BCBEC4",
  bright = "#DFE1E5",
  muted = "#7A7E85",
  dim = "#4E5157",
  keyword = "#CF8E6D",
  control = "#CF8E6D",
  func = "#56A8F5",
  type = "#86985D",
  string = "#6AAB73",
  number = "#2AACB8",
  constant = "#C77DBB",
  literal = "#CF8E6D",
  property = "#C77DBB",
  param = "#BCBEC4",
  special = "#BCBEC4",
  attr = "#B3AE60",
  ok = "#6AAB73",
  warn = "#F2C55C",
  err = "#F75464",
  info = "#56A8F5",
}, {
  -- plain text color: parameters and brackets
  { "#BCBEC4", { "@variable.parameter", "@parameter", "@lsp.type.parameter", "@punctuation.bracket" } },

  -- comments
  { "#7A7E85", { "Comment", "@comment" } },
  { "#5F826B", { "@comment.documentation", "@lsp.typemod.comment.documentation", "@lsp.mod.documentation" } },

  -- keyword color: use, struct/trait/enum, mut, Self, built-in types, {} in format strings
  {
    "#CF8E6D",
    {
      "@keyword.import",
      "Include",
      "@keyword.type",
      "Typedef",
      "@keyword.modifier",
      "Structure",
      "@lsp.type.selfTypeKeyword",
      "@type.builtin",
      "@lsp.type.builtinType",
      "@lsp.type.formatSpecifier",
    },
  },

  -- self and const names
  { "#D98EB3", { "@variable.builtin", "@lsp.type.selfKeyword" } },
  { "#C77DBB", { "@lsp.type.const" } },

  -- functions and methods, including std ones (HashMap::new, .insert, .to_string)
  {
    "#56A8F5",
    {
      "@function",
      "@function.call",
      "@function.method",
      "@function.method.call",
      "@function.builtin",
      "@function.rust",
      "@function.call.rust",
      "@lsp.type.function",
      "@lsp.type.function.rust",
      "@lsp.type.method",
      "@lsp.type.method.rust",
      "@lsp.typemod.function.declaration",
      "@lsp.typemod.function.defaultLibrary",
      "@lsp.typemod.function.defaultLibrary.rust",
      "@lsp.typemod.method.defaultLibrary",
      "@lsp.typemod.method.defaultLibrary.rust",
      "@lsp.typemod.method.reference.rust",
    },
  },

  -- macros, including std ones like println! and the ! itself
  {
    "#4EADE5",
    {
      "@function.macro",
      "@function.macro.rust",
      "@lsp.type.macro",
      "@lsp.type.macro.rust",
      "@lsp.typemod.macro.defaultLibrary",
      "@lsp.typemod.macro.library",
    },
  },
  -- attributes and lifetimes
  { "#B3AE60", { "@attribute", "@lsp.type.attributeBracket", "@lsp.type.builtinAttribute", "@lsp.type.deriveHelper" } },
  { "#20999D", { "@label", "@lifetime", "@lsp.type.lifetime" } },

  -- modules (std), traits, and derive names (Debug, Clone)
  { "#8D91DC", { "@module", "@lsp.type.namespace", "@lsp.type.interface", "@lsp.type.derive" } },

  -- enum variants
  { "#6DA1AB", { "@lsp.type.enumMember" } },
})
