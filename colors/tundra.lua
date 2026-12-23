vim.cmd("highlight clear")

local white = "#f3f4f6"
local black = "#111827"
local lightblack = "#192339"
local lighterblack = "#28395c"
local lightestblack = "#2d4067"
local purple = "#c4b5fd"
local blue = "#93c5fd"
local cyan = "#8db3bc"
local green = "#bbf7d0"
local yellow = "#f2deba"
local orange = "#fbc19d"
local pink = "#ffc1c1"
local red = "#ff8e8e"
local grey = "#6b7280"

---@type table<string, vim.api.keyset.highlight>
local t = vim.defaulttable(function(_) return {} end)

-- editor
t.Normal = {
    fg = white,
    bg = black,
}
t.Visual.bg = lightestblack
t.CursorLine.bg = lightblack
t.Cursor = {
    bg = red,
    fg = black,
}
t.MCursor = {
    bg = white,
    fg = black,
    bold = true,
}
t.TermCursor.bg = red

t.NormalFloat.link = "Normal"
t.FloatBorder.fg = lightblack
t.Search = {
    bg = yellow,
    fg = black,
    bold = true,
}
t.CurSearch = {
    bg = pink,
    fg = black,
    bold = true,
}
t.LineNr.fg = lighterblack
t.EndOfBuffer.fg = lighterblack
t.StatusLine.bg = lightblack
t.WinBar = {
    fg = red,
    bold = true,
}
t.WinBarNc.fg = lighterblack
t.WinSeparator.fg = t.StatusLine.bg
t.PmenuThumb.bg = lighterblack
t.Pmenu.bg = lightblack
t.PmenuSel = {
    bg = red,
    fg = t.Pmenu.bg,
}

t.ModeMsg.fg = red
t.MoreMsg.fg = red

t.OkMsg.fg = green
t.WarningMsg.fg = orange
t.ErrorMsg.fg = red

t.DiagnosticOk.fg = green
t.DiagnosticHint.fg = cyan
t.DiagnosticInfo.fg = blue
t.DiagnosticWarn.fg = orange
t.DiagnosticError.fg = red

t.Added.fg = green
t.Changed.fg = blue
t.Removed.fg = red

t.DiffAdd = {
    fg = black,
    bg = green,
}
t.DiffChange = {
    fg = black,
    bg = blue,
}
t.DiffDelete = {
    fg = black,
    bg = red,
}
t.DiffText = {
    fg = black,
    bg = orange,
}

-- statusline
t.User1 = {
    fg = black,
    bg = red,
    bold = true,
}

-- syntax
t.Keyword.fg = red
t.Statement.fg = red
t.Function.fg = purple
t.String.fg = green
t.Identifier.fg = blue
t.PreProc.fg = orange

t.Number.fg = orange
t.Constant.fg = orange
t.Special.fg = orange

t.Comment.fg = grey
t.Type.fg = yellow
t.Delimiter.fg = white
t.Operator.fg = pink

-- language specific
t["@lsp.type.modifier.java"].fg = red
t["@variable.member.sql"].fg = blue
t["@constructor.lua"].fg = white
t["@markup.heading.1.markdown"] = {
    fg = red,
    bold = true,
}
t["@markup.heading.2.markdown"] = {
    fg = orange,
    bold = true,
}
t["@markup.heading.3.markdown"] = {
    fg = yellow,
    bold = true,
}
t["@markup.heading.4.markdown"] = {
    fg = green,
    bold = true,
}
t["@markup.heading.5.markdown"] = {
    fg = blue,
    bold = true,
}
t["@markup.heading.6.markdown"] = {
    fg = purple,
    bold = true,
}

-- plugins: blink.cmp
t.BlinkCmpDocBorder.link = "FloatBorder"
t.BlinkCmpLabelMatch = {
    fg = blue,
    bold = true,
}

t.BlinkCmpKindMethod.fg = t.Function.fg
t.BlinkCmpKindFunction.fg = t.Function.fg
t.BlinkCmpKindConstructor.fg = t.Function.fg

t.BlinkCmpKindText.fg = t.Keyword.fg
t.BlinkCmpKindKeyword.fg = t.Keyword.fg

t.BlinkCmpKindField.fg = t.Identifier.fg
t.BlinkCmpKindVariable.fg = t.Identifier.fg
t.BlinkCmpKindProperty.fg = t.Identifier.fg

t.BlinkCmpKindEnum.fg = t.Constant.fg
t.BlinkCmpKindEnumMember.fg = t.Constant.fg
t.BlinkCmpKindConstant.fg = t.Constant.fg
t.BlinkCmpKindEvent.fg = t.Constant.fg
t.BlinkCmpKindValue.fg = t.Constant.fg

t.BlinkCmpKindUnit.fg = t.Number.fg

t.BlinkCmpKindOperator.fg = t.Operator.fg

t.BlinkCmpKindClass.fg = t.Type.fg
t.BlinkCmpKindInterface.fg = t.Type.fg
t.BlinkCmpKindTypeParameter.fg = t.Type.fg
t.BlinkCmpKindModule.fg = t.Type.fg
t.BlinkCmpKindStruct.fg = t.Type.fg

t.BlinkCmpKindColor.fg = white
t.BlinkCmpKindFolder.fg = orange
t.BlinkCmpKindFile.fg = green
t.BlinkCmpKindSnippet.fg = green
t.BlinkCmpKindReference.fg = pink

-- plugins: ibl
t.IblIndent.fg = lightblack
t.IblScope.fg = lighterblack

-- plugins: fzf
t.FzfLuaTitle = {
    fg = red,
    bold = true,
}
t.FzfLuaBorder.link = "FloatBorder"

-- plugins: neotree
t.NeoTreeDirectoryIcon.fg = orange
t.NeoTreeDirectoryName.fg = orange
t.NeoTreeGitAdded.link = "Added"
t.NeoTreeGitModified.link = "Changed"
t.NeoTreeGitDeleted.link = "Removed"

for group, opts in pairs(t) do
    vim.api.nvim_set_hl(0, group, opts)
end

--- terminal
vim.g.terminal_color_0 = black
vim.g.terminal_color_1 = red
vim.g.terminal_color_2 = green
vim.g.terminal_color_3 = yellow
vim.g.terminal_color_4 = blue
vim.g.terminal_color_5 = purple
vim.g.terminal_color_6 = grey -- should be cyan
vim.g.terminal_color_7 = white
