---@type LazyPluginSpec
return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = true,
    cmd = "FzfLua",
    init = function()
        local old_ui_select = vim.ui.select
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.ui.select = function(...)
            -- this is so that we are able to deregister fzf-lua ui_select
            vim.ui.select = old_ui_select
            -- to load fzf-lua which will register its ui_select
            require("fzf-lua")
            -- call it again after fzf-lua has registered its function
            vim.ui.select(...)
        end

        local autocmd = vim.api.nvim_create_autocmd
        local augroup = vim.api.nvim_create_augroup
        local set = vim.keymap.set

        ---@param ev vim.api.keyset.create_autocmd.callback_args
        local function on_lsp_attach(ev)
            local opts = { buf = ev.buf }
            set("n", "gd", function() require("fzf-lua").lsp_definitions() end, opts)
            set("n", "gr", function() require("fzf-lua").lsp_references() end, opts)
            set("n", "gI", function() require("fzf-lua").lsp_implementations() end, opts)
            set({ "n", "x" }, "<M-CR>", function() vim.lsp.buf.code_action() end, opts)
            set("n", "<F2>", function() vim.lsp.buf.rename() end, opts)
        end

        autocmd("LspAttach", {
            group = augroup("config.lsp.attach", { clear = true }),
            callback = on_lsp_attach,
        })

        set("n", "<Leader><Leader>", function()
            require("fzf-lua").files()
        end)
        set("n", "<Leader>sn", function()
            require("fzf-lua").files { cwd = vim.env.nvimconfig }
        end)
        set("n", "<Leader>st", function()
            require("fzf-lua").builtin()
        end)
        set("n", "<Leader>sr", function()
            require("fzf-lua").resume()
        end)
        set("n", "<Leader>sg", function()
            require("fzf-lua").live_grep()
        end)
        set("n", "<Leader>sk", function()
            require("fzf-lua").keymaps()
        end)
        set("n", "<Leader>sh", function()
            require("fzf-lua").help_tags()
        end)
        set("n", "<Leader>sH", function()
            require("fzf-lua").highlights()
        end)
        set("n", "<Leader>sb", function()
            require("fzf-lua").buffers()
        end)
        set("n", "<Leader>sl", function()
            require("fzf-lua").blines()
        end)
        set("n", "<Leader>sD", function()
            require("fzf-lua").diagnostics_document()
        end)
        set("n", "<Leader>sd", function()
            require("fzf-lua").diagnostics_workspace()
        end)
        set("n", "<Leader>s.", function()
            require("fzf-lua").oldfiles()
        end)
        set("n", "<C-CR>", function()
            require("fzf-lua").spell_suggest()
        end)

    end,
    config = function()
        local function neotree_reveal(filename)
            require("neo-tree.command").execute {
                reveal_force_cwd = true,
                reveal_file = filename,
            }
        end

        local function fzf_reveal(selected, opts)
            local fzf = require("fzf-lua.path")
            local info = fzf.entry_to_file(selected[1], opts, opts._uri)
            pcall(neotree_reveal, info.path)
        end

        local function fzf_copy_highlight(selected)
            if not selected or not selected[1] then return end
            local highlight = selected[1]:match("^%S+")
            vim.fn.setreg("+", highlight)
            vim.fn.setreg("*", highlight)
        end

        ---@type fzf-lua.Config|{}
        local opts = {
            fzf_colors = true,
            winopts = {
                ---@diagnostic disable-next-line: missing-fields
                preview = { winopts = { cursorline = false } },
                backdrop = 100,
                on_create = function()
                    -- see :h terminal-input
                    vim.keymap.set("t", "<C-\\>", "<C-\\><C-\\>", { buf = 0 })
                end,
            },
            keymap = {
                builtin = {
                    true,
                    ["<C-/>"] = "toggle-help",
                    ["<M-p>"] = "toggle-preview",
                    ["<C-u>"] = "unix-line-discard",
                    ["<C-d>"] = "",
                },
                fzf = {
                    true,
                    ["ctrl-d"] = "",
                    ["ctrl-q"] = "select-all+accept",
                },
            },
            actions = {
                files = {
                    true,
                    ["ctrl-\\"] = fzf_reveal,
                },
            },
            highlights = {
                actions = {
                    ["enter"] = fzf_copy_highlight,
                },
            },
            diagnostics = {
                "ivy",
                winopts = { preview = { winopts = { cursorline = false } } },
                cwd_only = true,
            },
            files = {
                cwd_prompt = false,
            },
            ui_select = function(ui_opts, items)
                local is_codeaction = ui_opts.kind == "codeaction"
                local has_preview = ui_opts.preview_item ~= nil or is_codeaction
                local height_percent = is_codeaction and 0.8 or 0.4
                local get_height = function()
                    local max_height = vim.o.lines - vim.o.cmdheight
                    local paddings = 4 -- for the 3 borders and the prompt
                    local compact_height = #items + paddings
                    local full_height = math.floor(max_height * height_percent)
                    local height = compact_height
                    if compact_height > full_height then
                        height = height_percent
                    end
                    return height
                end
                -- TODO: handle when VimResized
                local on_create = function()
                    local fzfwin = FzfLua.win.__SELF()
                    local old_fn = fzfwin.toggle_preview
                    fzfwin.toggle_preview = function(self)
                        if self.preview_hidden then
                            self._o.winopts.height = height_percent
                        else
                            self._o.winopts.height = get_height()
                        end
                        old_fn(self)
                    end
                end

                return {
                    winopts = {
                        row = 0.5,
                        col = 0.5,
                        width = 0.4,
                        height = get_height(),
                        preview = {
                            hidden = true,
                            title = false,
                        },
                        on_create = has_preview and on_create or nil,
                    },
                }
            end,
        }
        require("fzf-lua").setup(opts)
    end,
}
