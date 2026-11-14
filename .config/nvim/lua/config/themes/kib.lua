local M = {}

function M.apply()
	vim.o.termguicolors = true
	vim.o.background = "dark"

	vim.cmd("highlight clear")

	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	local p = {
		bg         = "#00001c",
		fg         = "#c4c4cc",
		dim        = "#858594",
		comment    = "#666674",

		keyword    = "#ffb347",
		string     = "#ffd97a",
		number     = "#ff9966",
		func       = "#ffc266",
		type       = "#ffcc66",

		identifier = "#68d4d4",
		member     = "#a8e8e8",

		menu       = "#1a1a3a",
		line       = "#0a0a30",
		border     = "#30305a",
		selection  = "#333355",

		error      = "#ff5555",
		warn       = "#ffaa33",
		info       = "#88ccff",
		hint       = "#88ffcc",

		added      = "#44ff88",
		removed    = "#ff4466",
		changed    = "#ffaa44",
	}

	local hl = vim.api.nvim_set_hl

	-- UI
	hl(0, "Normal", {
		fg = p.fg,
		bg = p.bg,
	})

	hl(0, "NormalNC", {
		fg = p.dim,
		bg = p.bg,
	})

	hl(0, "NormalFloat", {
		fg = p.fg,
		bg = p.menu,
	})

	hl(0, "FloatBorder", {
		fg = p.border,
		bg = p.menu,
	})

	hl(0, "LineNr", {
		fg = p.dim,
	})

	hl(0, "CursorLine", {
		bg = p.line,
	})

	hl(0, "CursorLineNr", {
		fg = p.fg,
		bg = p.line,
		bold = true,
	})

	hl(0, "Visual", {
		bg = p.selection,
	})

	hl(0, "Search", {
		fg = p.bg,
		bg = p.keyword,
	})

	hl(0, "IncSearch", {
		fg = p.bg,
		bg = p.func,
	})

	hl(0, "Pmenu", {
		fg = p.fg,
		bg = p.menu,
	})

	hl(0, "PmenuSel", {
		fg = p.bg,
		bg = p.keyword,
	})

	hl(0, "StatusLine", {
		fg = p.fg,
		bg = p.menu,
	})

	hl(0, "StatusLineNC", {
		fg = p.dim,
		bg = p.menu,
	})

	hl(0, "WinSeparator", {
		fg = p.border,
	})

	hl(0, "SignColumn", {
		bg = p.bg,
	})

	hl(0, "EndOfBuffer", {
		fg = p.bg,
	})

	-- Base syntax
	hl(0, "Comment", {
		fg = p.comment,
		italic = true,
	})

	hl(0, "String", {
		fg = p.string,
	})

	hl(0, "Character", {
		fg = p.string,
	})

	hl(0, "Number", {
		fg = p.number,
	})

	hl(0, "Float", {
		fg = p.number,
	})

	hl(0, "Boolean", {
		fg = p.keyword,
	})

	hl(0, "Keyword", {
		fg = p.keyword,
	})

	hl(0, "Statement", {
		fg = p.keyword,
	})

	hl(0, "Conditional", {
		fg = p.keyword,
	})

	hl(0, "Repeat", {
		fg = p.keyword,
	})

	hl(0, "Function", {
		fg = p.func,
	})

	hl(0, "Type", {
		fg = p.type,
	})

	hl(0, "Identifier", {
		fg = p.identifier,
	})

	hl(0, "Operator", {
		fg = p.fg,
	})

	hl(0, "Delimiter", {
		fg = p.fg,
	})

	hl(0, "Special", {
		fg = p.func,
	})

	-- Treesitter
	hl(0, "@comment", {
		link = "Comment",
	})

	hl(0, "@string", {
		link = "String",
	})

	hl(0, "@character", {
		link = "Character",
	})

	hl(0, "@number", {
		link = "Number",
	})

	hl(0, "@boolean", {
		link = "Boolean",
	})

	hl(0, "@keyword", {
		link = "Keyword",
	})

	hl(0, "@keyword.function", {
		link = "Keyword",
	})

	hl(0, "@keyword.operator", {
		link = "Keyword",
	})

	hl(0, "@function", {
		fg = p.func,
	})

	hl(0, "@function.call", {
		fg = p.func,
	})

	hl(0, "@function.method", {
		fg = p.func,
	})

	hl(0, "@type", {
		fg = p.type,
	})

	hl(0, "@type.builtin", {
		fg = p.type,
	})

	hl(0, "@variable", {
		fg = p.fg,
	})

	hl(0, "@variable.builtin", {
		fg = p.keyword,
	})

	hl(0, "@variable.member", {
		fg = p.member,
	})

	hl(0, "@property", {
		fg = p.member,
	})

	hl(0, "@constant", {
		fg = p.number,
	})

	hl(0, "@operator", {
		fg = p.fg,
	})

	hl(0, "@punctuation.bracket", {
		fg = p.fg,
	})

	hl(0, "@punctuation.delimiter", {
		fg = p.dim,
	})

	-- Markdown
	hl(0, "@markup.heading", {
		fg = p.keyword,
		bold = true,
	})

	hl(0, "@markup.heading.1", {
		fg = p.keyword,
		bold = true,
	})

	hl(0, "@markup.heading.2", {
		fg = p.func,
		bold = true,
	})

	hl(0, "@markup.heading.3", {
		fg = p.type,
		bold = true,
	})

	hl(0, "@markup.heading.4", {
		fg = p.string,
		bold = true,
	})

	hl(0, "@markup.heading.5", {
		fg = p.identifier,
		bold = true,
	})

	hl(0, "@markup.heading.6", {
		fg = p.member,
		bold = true,
	})

	hl(0, "@markup.bold", {
		fg = p.fg,
		bold = true,
	})

	hl(0, "@markup.italic", {
		fg = p.fg,
		italic = true,
	})

	hl(0, "@markup.strikethrough", {
		fg = p.dim,
		strikethrough = true,
	})

	hl(0, "@markup.link", {
		fg = p.info,
	})

	hl(0, "@markup.link.label", {
		fg = p.identifier,
		underline = true,
	})

	hl(0, "@markup.link.url", {
		fg = p.info,
		underline = true,
	})

	hl(0, "@markup.raw", {
		fg = p.string,
	})

	hl(0, "@markup.raw.block", {
		fg = p.string,
	})

	hl(0, "@markup.quote", {
		fg = p.comment,
		italic = true,
	})

	hl(0, "@markup.list", {
		fg = p.keyword,
	})

	hl(0, "@markup.list.checked", {
		fg = p.added,
	})

	hl(0, "@markup.list.unchecked", {
		fg = p.dim,
	})

	-- Markdown fallback
	hl(0, "markdownH1", {
		fg = p.keyword,
		bold = true,
	})

	hl(0, "markdownH2", {
		fg = p.func,
		bold = true,
	})

	hl(0, "markdownH3", {
		fg = p.type,
		bold = true,
	})

	hl(0, "markdownCode", {
		fg = p.string,
	})

	hl(0, "markdownCodeBlock", {
		fg = p.string,
	})

	hl(0, "markdownUrl", {
		fg = p.info,
		underline = true,
	})

	hl(0, "markdownLinkText", {
		fg = p.identifier,
	})

	-- Diagnostics
	hl(0, "DiagnosticError", {
		fg = p.error,
	})

	hl(0, "DiagnosticWarn", {
		fg = p.warn,
	})

	hl(0, "DiagnosticInfo", {
		fg = p.info,
	})

	hl(0, "DiagnosticHint", {
		fg = p.hint,
	})

	hl(0, "DiagnosticUnderlineError", {
		undercurl = true,
		sp = p.error,
	})

	hl(0, "DiagnosticUnderlineWarn", {
		undercurl = true,
		sp = p.warn,
	})

	hl(0, "DiagnosticUnderlineInfo", {
		undercurl = true,
		sp = p.info,
	})

	hl(0, "DiagnosticUnderlineHint", {
		undercurl = true,
		sp = p.hint,
	})

	-- Diff
	hl(0, "DiffAdd", {
		fg = p.added,
	})

	hl(0, "DiffDelete", {
		fg = p.removed,
	})

	hl(0, "DiffChange", {
		fg = p.changed,
	})

	hl(0, "@diff.plus", {
		fg = p.added,
	})

	hl(0, "@diff.minus", {
		fg = p.removed,
	})

	hl(0, "@diff.delta", {
		fg = p.changed,
	})
end

return M
