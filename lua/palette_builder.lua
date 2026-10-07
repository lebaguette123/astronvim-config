-- shared builder: loads astrodark as a base, then applies a palette on top
return function(name, p, extra)
  vim.cmd.colorscheme "astrodark"

  local hl = {
    Normal = { fg = p.fg, bg = p.bg },
    NormalNC = { fg = p.fg, bg = p.bg },
    NormalFloat = { fg = p.fg, bg = p.panel },
    FloatBorder = { fg = p.border, bg = p.panel },
    FloatTitle = { fg = p.muted, bg = p.panel, bold = true },
    SignColumn = { bg = p.bg },
    EndOfBuffer = { fg = p.bg },
    WinSeparator = { fg = p.border, bg = p.bg },
    VertSplit = { fg = p.border, bg = p.bg },
    ColorColumn = { bg = p.panel },
    CursorLine = { bg = p.panel },
    CursorLineNr = { fg = p.bright, bold = true },
    LineNr = { fg = p.dim },
    Folded = { fg = p.muted, bg = p.panel },
    Whitespace = { fg = p.border },
    NonText = { fg = p.border },
    MatchParen = { fg = p.bright, bg = p.select, bold = true },
    Visual = { bg = p.select },
    Search = { fg = p.bright, bg = p.raised },
    IncSearch = { fg = p.bg, bg = p.warn },
    Pmenu = { fg = p.fg, bg = p.panel },
    PmenuSel = { fg = p.bright, bg = p.select },
    PmenuSbar = { bg = p.raised },
    PmenuThumb = { bg = p.border },
    StatusLine = { fg = p.fg, bg = p.panel },
    StatusLineNC = { fg = p.muted, bg = p.panel },
    TabLine = { fg = p.muted, bg = p.panel },
    TabLineSel = { fg = p.bright, bg = p.raised },
    TabLineFill = { bg = p.bg },
    DiagnosticError = { fg = p.err },
    DiagnosticWarn = { fg = p.warn },
    DiagnosticInfo = { fg = p.info },
    DiagnosticHint = { fg = p.muted },
    DiagnosticOk = { fg = p.ok },
    DiagnosticUnderlineError = { sp = p.err, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.warn, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.muted, undercurl = true },
    DiffAdd = { bg = p.raised },
    DiffChange = { bg = p.panel },
    DiffDelete = { bg = p.panel },
    DiffText = { bg = p.select },
    GitSignsAdd = { fg = p.ok },
    GitSignsChange = { fg = p.info },
    GitSignsDelete = { fg = p.err },
    NeoTreeNormal = { fg = p.fg, bg = p.panel },
    NeoTreeNormalNC = { fg = p.fg, bg = p.panel },
    NeoTreeEndOfBuffer = { fg = p.panel, bg = p.panel },
    NeoTreeWinSeparator = { fg = p.border, bg = p.panel },
    NeoTreeDirectoryName = { fg = p.fg },
    NeoTreeDirectoryIcon = { fg = p.keyword },
    NeoTreeRootName = { fg = p.bright, bold = true },
    TelescopeNormal = { fg = p.fg, bg = p.panel },
    TelescopeBorder = { fg = p.border, bg = p.panel },
    TelescopePromptNormal = { fg = p.bright, bg = p.raised },
    TelescopePromptBorder = { fg = p.raised, bg = p.raised },
    TelescopeSelection = { fg = p.bright, bg = p.select },
    TelescopeMatching = { fg = p.warn, bold = true },
  }

  local syntax = {
    { p.keyword, { "Keyword", "Statement", "@keyword", "@lsp.type.keyword" } },
    { p.control, { "Conditional", "Repeat", "@keyword.conditional", "@keyword.repeat" } },
    {
      p.func,
      {
        "Function",
        "@function",
        "@function.call",
        "@function.method",
        "@function.method.call",
        "@lsp.type.function",
        "@lsp.type.method",
      },
    },
    {
      p.type,
      {
        "Type",
        "@type",
        "@type.builtin",
        "@lsp.type.type",
        "@lsp.type.class",
        "@lsp.type.struct",
        "@lsp.type.interface",
        "@lsp.type.enum",
      },
    },
    { p.string, { "String", "@string" } },
    { p.number, { "Number", "Float", "@number", "@number.float" } },
    { p.constant, { "Constant", "@constant", "@constant.macro", "@lsp.type.enumMember" } },
    { p.literal, { "Boolean", "@boolean", "@constant.builtin" } },
    { p.property, { "@property", "@variable.member", "@field", "@lsp.type.property" } },
    { p.param, { "@variable.parameter", "@parameter", "@lsp.type.parameter" }, { italic = true } },
    { p.fg, { "Identifier", "@variable" } },
    { p.special, { "Special" } },
    { p.attr, { "@attribute", "@lsp.type.decorator", "@tag.attribute.tsx" } },
    { p.muted, { "Comment", "@comment", "@comment.documentation" }, { italic = true } },
  }
  vim.list_extend(syntax, extra or {})
  for _, item in ipairs(syntax) do
    for _, group in ipairs(item[2]) do
      hl[group] = vim.tbl_extend("force", { fg = item[1] }, item[3] or {})
    end
  end

  for group, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  vim.g.colors_name = name
end
