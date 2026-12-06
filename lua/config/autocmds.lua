local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

autocmd("ColorScheme", {
    group = augroup("config.colorscheme", { clear = true }),
    callback = function()
        local hl = vim.api.nvim_set_hl
        hl(0, "FloatBorder", { link = "Normal" })
        hl(0, "FloatTitle", { link = "Normal" })
        hl(0, "NormalFloat", { link = "Normal" })
        hl(0, "WinBar", { update = true, bg = "bg" })
        hl(0, "WinBarNC", { update = true, bg = "bg" })
    end,
})

autocmd("LspProgress", {
    group = augroup("config.lsp.progress", { clear = true }),
    callback = function(ev)
        if vim.g.no_lsp_progress then return end
        local value = ev.data.params.value
        if value.percentage then
            value.percentage = math.min(value.percentage, 100)
            value.percentage = math.max(value.percentage, 0)
        end
        --- TODO: research if multiple concurrent lsp client can use the same token.
        vim.api.nvim_echo({ { value.message or "done" } }, false, {
            id = "lsp." .. ev.data.params.token,
            kind = "progress",
            source = "vim.lsp",
            title = value.title,
            status = value.kind ~= "end" and "running" or "success",
            percent = value.percentage,
        })
    end,
})

local enable_treesitter = {
    bash = true,
    sh = true,
    c = true,
    cpp = true,
    html = true,
    java = true,
    javascript = true,
    json = true,
    latex = true,
    python = true,
    typescript = true,
    xml = true,
}

autocmd("FileType", {
    group = augroup("config.treesitter", { clear = true }),
    callback = function(ev)
        local ft = ev.match
        if enable_treesitter[ft] then
            vim.treesitter.start()
        end
    end,
})
