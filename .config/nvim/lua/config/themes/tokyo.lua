local M = {}

function M.apply()
	vim.o.termguicolors = true
	vim.o.background = "dark"

	vim.cmd("highlight clear")

	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	local p = {
		bg      = "#00001c",
		fg      = "#b8c0d8",
		dim     = "#686884",
		comment = "#555574",

		purple  = "#a78bda",
		blue    = "#7199e0",
		cyan    = "#6bbbc9",
		green   = "#8ebd82",
		orange  = "#df9468",
		yellow  = "#d4b475",
		red     = "#df7185",

		menu    = "#0c0c28",
		line    = "#080824",
		border  = "#242448",
		select  = "#282848",
	}

	local function hl(name, opts)
		vim.api.nvim_set_hl(0, name, opts)
	end

	-- UI
	hl("Normal",       { fg = p.fg, bg = p.bg })
	hl("NormalNC",     { fg = p.dim, bg = p.bg })
	hl("NormalFloat",  { fg = p.fg, bg = p.menu })
	hl("FloatBorder",  { fg = p.border, bg = p.menu })
	hl("LineNr",       { fg = p.dim })
	hl("CursorLine",   { bg = p.line })
	hl("CursorLineNr", { fg = p.blue, bold = true })
	hl("Visual",       { bg = p.select })
	hl("Search",       { fg = p.bg, bg = p.yellow })
	hl("IncSearch",    { fg = p.bg, bg = p.orange })
	hl("Pmenu",        { fg = p.fg, bg = p.menu })
	hl("PmenuSel",     { fg = p.bg, bg = p.blue })
	hl("StatusLine",   { fg = p.fg, bg = p.menu })
	hl("StatusLineNC", { fg = p.dim, bg = p.menu })
	hl("WinSeparator", { fg = p.border })
	hl("SignColumn",   { bg = p.bg })
	hl("EndOfBuffer",  { fg = p.bg })

	-- Syntax
	hl("Comment",     { fg = p.comment, italic = true })
	hl("String",      { fg = p.green })
	hl("Character",   { fg = p.green })
	hl("Number",      { fg = p.orange })
	hl("Float",       { fg = p.orange })
	hl("Boolean",     { fg = p.orange })
	hl("Constant",    { fg = p.orange })
	hl("Keyword",     { fg = p.purple })
	hl("Statement",   { fg = p.purple })
	hl("Conditional", { fg = p.purple })
	hl("Repeat",      { fg = p.purple })
	hl("Function",    { fg = p.blue })
	hl("Type",        { fg = p.cyan })
	hl("Identifier",  { fg = p.fg })
	hl("Operator",    { fg = p.cyan })
	hl("Delimiter",   { fg = p.dim })
	hl("Special",     { fg = p.yellow })
	hl("PreProc",     { fg = p.purple })

	-- Treesitter
	hl("@variable",              { fg = p.fg })
	hl("@variable.builtin",      { fg = p.purple })
	hl("@variable.member",       { fg = p.cyan })
	hl("@variable.parameter",    { fg = p.yellow })
	hl("@property",              { fg = p.cyan })
	hl("@function",              { fg = p.blue })
	hl("@function.call",         { fg = p.blue })
	hl("@function.method",       { fg = p.blue })
	hl("@keyword",               { fg = p.purple })
	hl("@keyword.function",      { fg = p.purple })
	hl("@type",                  { fg = p.cyan })
	hl("@type.builtin",          { fg = p.cyan })
	hl("@constant",              { fg = p.orange })
	hl("@operator",              { fg = p.cyan })
	hl("@punctuation.bracket",   { fg = p.fg })
	hl("@punctuation.delimiter", { fg = p.dim })

	-- Markdown
	hl("@markup.heading",       { fg = p.blue, bold = true })
	hl("@markup.heading.1",     { fg = p.purple, bold = true })
	hl("@markup.heading.2",     { fg = p.blue, bold = true })
	hl("@markup.heading.3",     { fg = p.cyan, bold = true })
	hl("@markup.heading.4",     { fg = p.green, bold = true })
	hl("@markup.heading.5",     { fg = p.yellow, bold = true })
	hl("@markup.heading.6",     { fg = p.orange, bold = true })
	hl("@markup.bold",          { fg = p.fg, bold = true })
	hl("@markup.italic",        { fg = p.fg, italic = true })
	hl("@markup.raw",       { fg = p.green })
	hl("@markup.raw.block", { fg = p.fg })
	hl("@markup.link",          { fg = p.blue, underline = true })
	hl("@markup.link.label",    { fg = p.cyan })
	hl("@markup.quote",         { fg = p.dim, italic = true })
	hl("@markup.list",          { fg = p.purple })
	hl("@markup.list.checked",  { fg = p.green })
	
	-- Render Markdown
	hl("RenderMarkdownCode",       { bg = p.line })
	hl("RenderMarkdownCodeInline", { fg = p.green, bg = p.menu })
	hl("RenderMarkdownCodeBorder", { bg = p.line })
	
	hl("RenderMarkdownH1Bg", { bg = p.bg })
	hl("RenderMarkdownH2Bg", { bg = p.bg })
	hl("RenderMarkdownH3Bg", { bg = p.bg })
	hl("RenderMarkdownH4Bg", { bg = p.bg })
	hl("RenderMarkdownH5Bg", { bg = p.bg })
	hl("RenderMarkdownH6Bg", { bg = p.bg })
	
	hl("RenderMarkdownBullet",    { fg = p.purple })
	hl("RenderMarkdownQuote",     { fg = p.dim })
	hl("RenderMarkdownLink",      { fg = p.blue })
	hl("RenderMarkdownDash",      { fg = p.border })
	hl("RenderMarkdownTableHead", { fg = p.cyan })
	hl("RenderMarkdownTableRow",  { fg = p.dim })
	hl("RenderMarkdownChecked",   { fg = p.green })
	hl("RenderMarkdownUnchecked", { fg = p.dim })
	-- Diagnostics
	hl("DiagnosticError", { fg = p.red })
	hl("DiagnosticWarn",  { fg = p.yellow })
	hl("DiagnosticInfo",  { fg = p.blue })
	hl("DiagnosticHint",  { fg = p.cyan })

	-- Diff
	hl("DiffAdd",     { fg = p.green })
	hl("DiffDelete",  { fg = p.red })
	hl("DiffChange",  { fg = p.orange })
	hl("@diff.plus",  { fg = p.green })
	hl("@diff.minus", { fg = p.red })
	hl("@diff.delta", { fg = p.orange })
end

return M
