local M = {}

-- TODO: create a more customizable setup

---@param filename string
---@param showflags boolean
---@param context? string
---@return string
M.statusline_builder = function(filename, showflags, context)
    local rightside_sep = "%#Keyword#\u{e0b3}%*"
    local leftside_sep = "%#Keyword#\u{e0b1}%*"
    local parts = {
        context and context ~= "" and ("%%1* %s "):format(context) or "",
        "%#Keyword#\u{e0b0}%* %<",
        showflags and ("%s%%( %%#Keyword#%%h%%m%%r%%*%%)"):format(filename) or filename,
        " ",
        leftside_sep,
        " %l ",
        leftside_sep,
        " %c%V ",
        leftside_sep,
        "%= ",
        rightside_sep,
        " %P ",
        rightside_sep,
        " %n ",
        "%#Keyword#\u{e0b2}%*",
    }
    return table.concat(parts)
end

return M
