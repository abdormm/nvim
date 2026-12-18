vim.cmd("highlight clear")

local white = "#f3f4f6"
local black = "#111827"
local lightblack = "#192339"
local lighterblack = "#28395c"
local purple = "#c4b5fd"
local blue = "#93c5fd"
local green = "#bbf7d0"
local yellow = "#f2deba"
local orange = "#fbc19d"
local pink = "#ffc1c1"
local red = "#ff8e8e"
local grey = '#6b7280'

---@type table<string, vim.api.keyset.highlight>
local t = vim.defaulttable(function(_) return {} end)

-- editor
t.Normal = {
    fg = white,
    bg = black,
}
t.Visual.bg = lightblack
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

-- plugins: blink.cmp
t.BlinkCmpDocBorder.link = "FloatBorder"
t.BlinkCmpLabelMatch = {
    fg = blue,
    bold = true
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

t.BlinkCmpKindColor.fg =  white
t.BlinkCmpKindFolder.fg = yellow
t.BlinkCmpKindFile.fg = green
t.BlinkCmpKindSnippet.fg = green
t.BlinkCmpKindReference.fg = pink

-- pugins: ibl
t.IblIndent.fg = lightblack
t.IblScope.fg = lighterblack

-- plugins: fzf
t.FzfLuaTitle = {
    fg = red,
    bold = true,
}
t.FzfLuaBorder.link = "FloatBorder"

for group, opts in pairs(t) do
    vim.api.nvim_set_hl(0, group, opts)
end
