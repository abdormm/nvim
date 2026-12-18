---@type LazyPluginSpec
return {
    "mfussenegger/nvim-jdtls",
    lazy = false,
    config = function()
        local api = vim.api
        local group = api.nvim_create_augroup("plugins.jdtls.class", { clear = true })
        api.nvim_create_autocmd("BufWinEnter", {
            group = group,
            pattern = "jdt://*",
            callback = function(ev)
                local jar, pack, class = ev.file:match("jdt://contents/(.-)/(.-)/(.-)%.")
                local winbar_pattern = "%%= %s.class "
                local status_pattern = " %%#Keyword#%s%%* | %%#Special#%s%%* | %s.class%%*:%%#Keyword#%%l%%*:%%#Keyword#%%c%%v%%* %%= %%P | %%n"
                if vim.o.winbar ~= "" then
                    vim.wo.winbar = winbar_pattern:format(class)
                end
                vim.wo.statusline = status_pattern:format(jar,pack, class)
            end
        })
    end,
}
