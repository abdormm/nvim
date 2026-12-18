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
                if vim.o.winbar ~= "" then
                    vim.wo.winbar = winbar_pattern:format(class)
                end
                local full_class = ("%s.%s.class"):format(pack, class)
                vim.wo.statusline = require("util.ui").statusline_builder(full_class, false, jar)
            end
        })
    end,
}
