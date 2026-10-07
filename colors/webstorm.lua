-- WebStorm-style colorscheme (first pass: TypeScript + TSX)
-- Place at: C:\Users\jigre\AppData\Local\nvim\colors\webstorm.lua
-- Use with: :colorscheme webstorm

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "webstorm"
vim.o.termguicolors = true
vim.o.background = "dark"

-- Palette (all values read from WebStorm) ------------------------------------
local c = {
  bg          = "#191A1C",
  fg          = "#BCBEC4",
  local_var   = "#A9B7C6",
  global_var  = "#C77DBA",
  keyword     = "#CF8E6D",
  string      = "#6AAB73",
  number      = "#2AACB8",
  regex       = "#42C3D4",
  comment     = "#7A7E85",
  doc         = "#5F826B",
  doc_tag     = "#67A37C",
  doc_value   = "#ABADB3",
  func        = "#56A8F5",
  field       = "#C77DBB", -- fields, properties, enum members, UPPER_CASE constants
  type_param  = "#507874",
  decorator   = "#B3AE60",
  html_tag    = "#D5B778",
  comp_tag    = "#2FBAA3",
  attr_name   = "#BABABA",
  unused      = "#6F737A",
  err         = "#6F737A", -- as read; likely wrong or too dim, see notes
  warn        = "#C29E4A",
}

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- Editor UI (placeholders, not read from WebStorm) ---------------------------
hl("Normal",       { fg = c.fg, bg = c.bg })
hl("NormalFloat",  { fg = c.fg, bg = c.bg })
hl("NonText",      { fg = "#4B5059" })
hl("LineNr",       { fg = "#4B5059" })
hl("CursorLineNr", { fg = "#A1A3AB" })
hl("CursorLine",   { bg = "#1F2022" })
hl("Visual",       { bg = "#2E436E" })
hl("Search",       { bg = "#32593D" })
hl("IncSearch",    { bg = "#155221" })
hl("MatchParen",   { bg = "#43454A" })
hl("Pmenu",        { fg = c.fg, bg = "#1F2022" })
hl("PmenuSel",     { bg = "#2E436E" })
hl("VertSplit",    { fg = "#393B40" })
hl("WinSeparator", { fg = "#393B40" })

-- Legacy syntax groups (fallback for non-treesitter filetypes) ----------------
hl("Comment",    { fg = c.comment })
hl("Constant",   { fg = c.field })
hl("String",     { fg = c.string })
hl("Number",     { fg = c.number })
hl("Boolean",    { fg = c.keyword })
hl("Identifier", { fg = c.fg })
hl("Function",   { fg = c.func })
hl("Statement",  { fg = c.keyword })
hl("Keyword",    { fg = c.keyword })
hl("Operator",   { fg = c.fg })
hl("PreProc",    { fg = c.keyword })
hl("Type",       { fg = c.fg })
hl("Special",    { fg = c.fg })
hl("Delimiter",  { fg = c.fg })

-- Treesitter -----------------------------------------------------------------
hl("@variable",                  { fg = c.fg })
hl("@variable.parameter",        { fg = c.fg })
hl("@variable.builtin",          { fg = c.keyword })   -- this, super
hl("@variable.member",           { fg = c.field })
hl("@property",                  { fg = c.field })

hl("@constant",                  { fg = c.field })     -- UPPER_CASE
hl("@constant.builtin",          { fg = c.keyword })   -- null, undefined
hl("@boolean",                   { fg = c.keyword })
hl("@number",                    { fg = c.number })
hl("@number.float",              { fg = c.number })
hl("@string",                    { fg = c.string })
hl("@string.regexp",             { fg = c.regex })
hl("@string.escape",             { fg = c.keyword })

hl("@keyword",                   { fg = c.keyword })   -- import/export/return/etc. fall back to this
hl("@operator",                  { fg = c.fg })
hl("@punctuation",               { fg = c.fg })
hl("@punctuation.bracket",       { fg = c.fg })
hl("@punctuation.delimiter",     { fg = c.fg })
hl("@punctuation.special",       { fg = c.fg })        -- ${ } in template literals

hl("@function",                  { fg = c.func })
hl("@function.call",             { fg = c.func })
hl("@function.method",           { fg = c.func })
hl("@function.method.call",      { fg = c.func })
hl("@constructor",               { fg = c.fg })        -- class name in `new Foo()`

hl("@type",                      { fg = c.fg })        -- class, interface, type alias, enum
hl("@type.builtin",              { fg = c.keyword })   -- string, number, any, void
hl("@type.parameter",            { fg = c.type_param })
hl("@module",                    { fg = c.fg })
hl("@attribute",                 { fg = c.decorator }) -- decorators

hl("@comment",                   { fg = c.comment })
hl("@comment.documentation",     { fg = c.doc })
-- jsdoc injection; names are best guesses, verify with :Inspect
hl("@keyword.jsdoc",             { fg = c.doc_tag })
hl("@variable.jsdoc",            { fg = c.doc_value })
hl("@type.jsdoc",                { fg = c.doc_value })

-- TSX / JSX
hl("@tag",                       { fg = c.comp_tag })  -- component tags
hl("@tag.builtin",               { fg = c.html_tag })  -- div, span
hl("@tag.delimiter",             { fg = c.html_tag })  -- < > />
hl("@tag.attribute",             { fg = c.attr_name })

-- LSP semantic tokens (tsserver) --------------------------------------------
hl("@lsp.type.variable",         { fg = c.global_var }) -- module-level / imported
hl("@lsp.typemod.variable.local",{ fg = c.local_var })  -- local variables win over the line above
hl("@lsp.type.parameter",        { fg = c.fg })
hl("@lsp.type.property",         { fg = c.field })
hl("@lsp.type.enumMember",       { fg = c.field })
hl("@lsp.type.function",         { fg = c.func })       -- also const arrow functions
hl("@lsp.type.method",           { fg = c.func })
hl("@lsp.type.class",            { fg = c.fg })
hl("@lsp.type.interface",        { fg = c.fg })
hl("@lsp.type.type",             { fg = c.fg })
hl("@lsp.type.enum",             { fg = c.fg })
hl("@lsp.type.namespace",        { fg = c.fg })
hl("@lsp.type.typeParameter",    { fg = c.type_param })
hl("@lsp.type.decorator",        { fg = c.decorator })

-- Diagnostics ----------------------------------------------------------------
hl("DiagnosticUnnecessary",      { fg = c.unused })
hl("DiagnosticUnderlineError",   { sp = c.err,  undercurl = true })
hl("DiagnosticUnderlineWarn",    { sp = c.warn, undercurl = true })
hl("DiagnosticError",            { fg = c.err })
hl("DiagnosticWarn",             { fg = c.warn })
