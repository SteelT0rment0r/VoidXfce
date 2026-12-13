-- Static colorscheme (blue palette)
local p = {
  bg          = "#0d0e12",
  bg_alt      = "#121318",
  bg_dim      = "#18191e",
  bg_float    = "#1e1f25",
  bg_sel      = "#24252b",
  fg          = "#faf8fe",
  fg_dim      = "#abaab0",
  muted       = "#75757a",
  muted2      = "#47474c",
  primary     = "#a5b9fe",
  primary_dim = "#97acef",
  primary_c   = "#8a9ee1",
  on_primary  = "#1e3571",
  secondary   = "#c4d0fe",
  secondary_c = "#39456b",
  tertiary    = "#ecd0ff",
  tertiary_c  = "#e2befe",
  error       = "#ff716c",
  border      = "#47474c",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.g.colors_name = "custom"

local function hi(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- Core UI (transparent/backgroundless)
hi("Normal",       { fg = p.fg, bg = "NONE" })
hi("NormalNC",     { fg = p.fg, bg = "NONE" })
hi("NormalFloat",  { fg = p.fg, bg = "NONE" })
hi("FloatBorder",  { fg = p.secondary, bg = "NONE" })
hi("FloatTitle",   { fg = p.primary, bg = "NONE", bold = true })
hi("CursorLine",   { bg = "NONE" })
hi("CursorLineNr", { fg = p.primary, bold = true })
hi("LineNr",       { fg = p.muted2 })
hi("SignColumn",   { fg = p.muted2, bg = "NONE" })
hi("VertSplit",    { fg = p.border })
hi("WinSeparator", { fg = p.border })
hi("StatusLine",   { fg = p.fg, bg = "NONE" })
hi("StatusLineNC", { fg = p.muted, bg = "NONE" })
hi("Pmenu",        { fg = p.fg, bg = "NONE" })
hi("PmenuSel",     { fg = p.bg, bg = p.primary, bold = true })
hi("PmenuSbar",    { bg = "NONE" })
hi("PmenuThumb",   { bg = p.secondary })
hi("Visual",       { bg = p.bg_sel })
hi("Search",       { fg = "#111111", bg = p.secondary })
hi("IncSearch",    { fg = "#111111", bg = p.tertiary })
hi("CurSearch",    { fg = "#111111", bg = p.primary, bold = true })
hi("MatchParen",   { fg = p.tertiary, bold = true, underline = true })
hi("ColorColumn",  { bg = p.bg_alt })
hi("Folded",       { fg = p.secondary, bg = p.bg_alt })
hi("FoldColumn",   { fg = p.muted, bg = p.bg })
hi("NonText",      { fg = p.muted2 })
hi("SpecialKey",   { fg = p.muted2 })
hi("Whitespace",   { fg = p.muted2 })
hi("EndOfBuffer",  { fg = p.muted2 })
hi("Directory",    { fg = p.primary, bold = true })
hi("Title",        { fg = p.primary, bold = true })
hi("ErrorMsg",     { fg = p.error, bold = true })
hi("WarningMsg",   { fg = p.tertiary, bold = true })
hi("ModeMsg",      { fg = p.primary, bold = true })
hi("MoreMsg",      { fg = p.secondary })
hi("Question",     { fg = p.secondary })

-- Syntax (distinct accent colors)
hi("Comment",      { fg = p.muted, italic = true })
hi("Constant",     { fg = p.tertiary })
hi("String",       { fg = p.secondary })
hi("Character",    { fg = p.secondary })
hi("Number",       { fg = p.tertiary })
hi("Boolean",      { fg = p.tertiary, bold = true })
hi("Float",        { fg = p.tertiary })
hi("Identifier",   { fg = p.primary_dim }) -- was white; now tinted
hi("Function",     { fg = p.primary, bold = true })
hi("Statement",    { fg = p.primary, bold = true })
hi("Conditional",  { fg = p.tertiary, bold = true })
hi("Repeat",       { fg = p.tertiary, bold = true })
hi("Label",        { fg = p.tertiary })
hi("Operator",     { fg = p.fg_dim })
hi("Keyword",      { fg = p.tertiary, bold = true })
hi("Exception",    { fg = p.error, bold = true })
hi("PreProc",      { fg = p.primary_dim })
hi("Include",      { fg = p.tertiary })
hi("Define",       { fg = p.tertiary })
hi("Macro",        { fg = p.primary_dim })
hi("Type",         { fg = p.secondary, bold = true })
hi("StorageClass", { fg = p.secondary, bold = true })
hi("Structure",    { fg = p.secondary })
hi("Typedef",      { fg = p.secondary })
hi("Special",      { fg = p.primary_dim })
hi("SpecialChar",  { fg = p.tertiary })
hi("Tag",          { fg = p.primary })
hi("Delimiter",    { fg = p.fg_dim })
hi("Underlined",   { fg = p.secondary, underline = true })
hi("Bold",         { bold = true })
hi("Italic",       { italic = true })
hi("Error",        { fg = p.error, bold = true })
hi("Todo",         { fg = "#111111", bg = p.secondary, bold = true })

-- Diagnostics
hi("DiagnosticError", { fg = p.error })
hi("DiagnosticWarn",  { fg = p.tertiary })
hi("DiagnosticInfo",  { fg = p.secondary })
hi("DiagnosticHint",  { fg = p.muted })
hi("DiagnosticOk",    { fg = p.primary })
hi("DiagnosticUnderlineError", { undercurl = true, sp = p.error })
hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = p.tertiary })
hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = p.secondary })
hi("DiagnosticUnderlineHint",  { undercurl = true, sp = p.muted })

-- Diff / Git
hi("DiffAdd",    { fg = p.primary, bg = p.bg_alt })
hi("DiffChange", { fg = p.secondary, bg = p.bg_alt })
hi("DiffDelete", { fg = p.error, bg = p.bg_alt })
hi("DiffText",   { fg = p.tertiary, bg = p.bg_sel, bold = true })
hi("Added",      { fg = p.primary })
hi("Changed",    { fg = p.secondary })
hi("Removed",    { fg = p.error })

-- Treesitter (distinct colors)
hi("@variable",           { fg = p.fg })
hi("@variable.builtin",   { fg = p.tertiary, italic = true })
hi("@variable.parameter", { fg = p.primary_dim })
hi("@variable.member",    { fg = p.secondary })
hi("@constant",           { fg = p.tertiary })
hi("@constant.builtin",   { fg = p.tertiary, bold = true })
hi("@module",             { fg = p.secondary })
hi("@string",             { fg = p.secondary })
hi("@string.escape",      { fg = p.tertiary })
hi("@number",             { fg = p.tertiary })
hi("@boolean",            { fg = p.tertiary, bold = true })
hi("@function",           { fg = p.primary, bold = true })
hi("@function.builtin",   { fg = p.primary, bold = true })
hi("@function.call",      { fg = p.primary })
hi("@function.method",    { fg = p.primary })
hi("@constructor",        { fg = p.secondary, bold = true })
hi("@keyword",            { fg = p.tertiary, bold = true })
hi("@keyword.return",     { fg = p.tertiary, bold = true })
hi("@keyword.function",   { fg = p.tertiary, bold = true })
hi("@operator",           { fg = p.fg_dim })
hi("@punctuation",        { fg = p.fg_dim })
hi("@punctuation.bracket",{ fg = p.fg_dim })
hi("@punctuation.delimiter",{ fg = p.fg_dim })
hi("@type",               { fg = p.secondary, bold = true })
hi("@type.builtin",       { fg = p.secondary, bold = true })
hi("@tag",                { fg = p.primary })
hi("@tag.attribute",      { fg = p.tertiary })
hi("@tag.delimiter",      { fg = p.fg_dim })
hi("@comment",            { fg = p.muted, italic = true })
hi("@property",           { fg = p.secondary })
hi("@field",              { fg = p.secondary })

-- Terminal colors inside nvim (:terminal) to match the colorscheme
vim.g.terminal_color_0  = p.bg
vim.g.terminal_color_1  = p.error
vim.g.terminal_color_2  = p.primary
vim.g.terminal_color_3  = p.secondary
vim.g.terminal_color_4  = p.tertiary
vim.g.terminal_color_5  = p.primary_c
vim.g.terminal_color_6  = p.secondary
vim.g.terminal_color_7  = p.fg
vim.g.terminal_color_8  = p.muted
vim.g.terminal_color_9  = p.error
vim.g.terminal_color_10 = p.primary
vim.g.terminal_color_11 = p.secondary
vim.g.terminal_color_12 = p.tertiary
vim.g.terminal_color_13 = p.tertiary_c
vim.g.terminal_color_14 = p.primary_dim
vim.g.terminal_color_15 = p.fg
