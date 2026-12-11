require("vim._core.ui2").enable({ enable = true })

-- options

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.wrap = false
vim.o.mouse = "a"
vim.o.clipboard = "unnamedplus"
vim.o.winborder = "rounded"
vim.o.cursorline = true
vim.o.cursorlineopt = "both"
vim.o.expandtab = true
vim.o.modeline = false
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.textwidth = 100
vim.o.scrolloff = 4
vim.o.showtabline = 1
vim.o.smoothscroll = false
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 4
vim.o.swapfile = false
vim.o.termguicolors = true
vim.o.signcolumn = "yes"
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.foldmethod = "manual"
vim.o.pumheight = 8
vim.o.autoread = true
vim.o.cot = "fuzzy,menu,noselect"
vim.o.undofile = true
vim.o.tags = "./tags;,tags" -- `ctags -R`
vim.o.makeprg = "make"
vim.o.inccommand = "split"
vim.diagnostic.config({
    underline = true,
    virtual_text = false,
    float = { border = "rounded" },
    severity_sort = true,
})
vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nohlsearch")
vim.cmd.packadd("nvim.difftool")
vim.cmd.packadd("nvim.tohtml")
vim.cmd.packadd("matchit")
vim.cmd.packadd("cfilter")
vim.pack.add({
    -- utils
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/kylechui/nvim-surround",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/kdheepak/lazygit.nvim",
    "https://github.com/stevearc/quicker.nvim",
    "https://github.com/ellisonleao/gruvbox.nvim",
    -- lsp stuff
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    'https://github.com/saghen/blink.lib',
    { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range("*") },
})


local function lsp_format(bufnr)
    vim.lsp.buf.format({ bufnr = bufnr, async = false, })
end

require("gruvbox").setup({
    italic = {
        strings = false
    },
    overrides = {
        GruvboxRedSign = { bg = "none" },
        GruvboxYellowSign = { bg = "none" },
        GruvboxBlueSign = { bg = "none" },
        GruvboxAquaSign = { bg = "none" },
    }
})
vim.cmd.colorscheme("gruvbox")

-- plugin setup

require('oil').setup({
    default_file_explorer = true,
    columns = { "icon", "permissions", "size", "mtime", },
    win_options = { signcolumn = "yes", },
    delete_to_trash = true,
    skip_confirm_for_simple_edits = true,
    prompt_save_on_select_new_entry = false,
    view_options = { show_hidden = true },
    keymaps = {
        ["!"] = {
            "actions.open_cmdline",
            opts = { shorten_path = false },
            desc = "Run command with selected file",
        },
    },
})

require('blink.cmp').setup({
    keymap = {
        preset = 'default',
        ['<C-n>'] = { 'show', 'select_next', 'fallback' },
        ['<CR>'] = { 'select_and_accept', 'fallback' },
    },
    completion = {
        menu = {
            border = "none",
            scrollbar = false
        },
        documentation = { auto_show = false },
    },
    sources = { default = { 'buffer', 'snippets', 'lsp', 'path' } },
    -- appearance = { nerd_font_variant = 'mono' }
})

require("quicker").setup({
    type_icons = { E = "E ", W = "W ", I = "I ", N = "N ", H = "H ", },
    keys = {
        {
            ">",
            function() require("quicker").expand({ before = 2, after = 2, add_to_existing = true }) end,
            desc = "Expand quickfix context",
        },
        {
            "<",
            function() require("quicker").collapse() end,
            desc = "Collapse quickfix context",
        },
    },
})
require("nvim-autopairs").setup()
require('mason').setup()
require("mason-lspconfig").setup { ensure_installed = {} }
require('gitsigns').setup {
    signs                        = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
    },
    signs_staged                 = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = '┆' },
    },
    signs_staged_enable          = true,
    signcolumn                   = true,
    numhl                        = false,
    linehl                       = false,
    word_diff                    = false,
    watch_gitdir                 = {
        follow_files = true
    },
    auto_attach                  = true,
    attach_to_untracked          = false,
    current_line_blame           = false,
    current_line_blame_opts      = {
        virt_text = true,
        virt_text_pos = 'eol',
        delay = 1000,
        ignore_whitespace = false,
        virt_text_priority = 100,
        use_focus = true,
    },
    current_line_blame_formatter = '<author>, <author_time:%R> - <summary>',
    blame_formatter              = nil,
    sign_priority                = 6,
    update_debounce              = 100,
    status_formatter             = nil,
    max_file_length              = 40000,
    preview_config               = {
        style = 'minimal',
        relative = 'cursor',
        row = 0,
        col = 1
    },
    on_attach                    = function(buf)
        local gs = require("gitsigns")
        local function mmap(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = buf
            vim.keymap.set(mode, l, r, opts)
        end
        mmap("n", "]c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
            else
                gs.nav_hunk('next')
            end
        end)
        mmap("n", "[c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
            else
                gs.nav_hunk('prev')
            end
        end)
        mmap("n", "do", function()
            if vim.wo.diff then
                vim.cmd.normal({ "do", bang = true })
            else
                gs.preview_hunk_inline()
            end
        end)
        mmap("n", "dO", function() gs.stage_hunk() end)
        mmap("n", "dp", function()
            if vim.wo.diff then
                vim.cmd.normal({ "dp", bang = true })
            else
                gs.reset_hunk()
            end
        end)
        mmap("x", "dp", function()
            if vim.wo.diff then
                vim.cmd.normal({ "dp", bang = true })
            else
                gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
            end
        end)
    end,
}

-- Keymap

vim.keymap.set({ "n", "x" }, "x", '"_x')
vim.keymap.set({ "n", "x" }, "c", '"_c')
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
vim.keymap.set("n", "<Esc>", function()
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
    vim.cmd.nohlsearch()
end)
vim.keymap.set("t", "<Esc>", function()
    if vim.bo.filetype == "lazygit" then
        return "<Esc>"
    end
    return "<C-\\><C-n>"
end, { expr = true })
vim.keymap.set("x", "<", "<gv")
vim.keymap.set("x", ">", ">gv")
vim.keymap.set("n", "<leader>bo", function()
    local current = vim.api.nvim_get_current_buf()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if buf ~= current and vim.api.nvim_buf_is_loaded(buf) then
            vim.api.nvim_buf_delete(buf, {})
        end
    end
end)
vim.keymap.set("n", "<S-h>", "<cmd>bp<cr>")
vim.keymap.set("n", "<S-l>", "<cmd>bn<cr>")
vim.keymap.set("n", "+", "<cmd>vertical resize +5<cr><cmd>resize +5<cr>")
vim.keymap.set("n", "<leader>|", "<cmd>vsplit<cr>")
vim.keymap.set("n", "<leader>_", "<cmd>split<cr>")
vim.keymap.set("n", "-", "<cmd>Oil<cr>")
vim.keymap.set("n", "<leader>q", function() require("quicker").toggle() end)
vim.keymap.set("n", "<leader>m", function() vim.diagnostic.setqflist() end)
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "<leader>f", ":Fd ")
vim.keymap.set("n", "<leader>/", ":Rg ")
vim.keymap.set("n", "<leader>lg", "<cmd>LazyGit<cr>")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "<S-n>", "Nzzzv")
vim.keymap.set("n", "*", "*zzzv")
vim.keymap.set("n", "#", "#zzzv")
vim.keymap.set("n", "ga", function()
    vim.fn.setreg("/", [[\<]] .. vim.fn.expand("<cword>") .. [[\>]])
    vim.cmd.normal({ "zqn", bang = true })
end)
vim.keymap.set("n", "<leader>yp", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    vim.notify("Yanked absolute path: " .. path)
end, { desc = "Yank absolute buffer path" })
vim.keymap.set("n", "<leader>cf", function()
    vim.cmd.edit(vim.fn.stdpath("config") .. "/init.lua")
end)
vim.keymap.set("n", "<leader>ud", function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end)
vim.keymap.set("n", "<leader>uh", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end)
vim.keymap.set("n", "<leader>dt", function()
    if vim.wo.diff then
        vim.cmd("diffoff!")
    else
        vim.cmd("windo diffthis")
    end
end)

-- Auto Command

vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function() vim.hl.hl_op() end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = '*', callback = function() pcall(vim.treesitter.start) end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function(event)
        vim.b[event.buf].format_on_save = false
        local exclude = { "gitcommit" }
        local buf = event.buf
        if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].vim_last_loc then
            return
        end
        vim.b[buf].vim_last_loc = true
        local mark = vim.api.nvim_buf_get_mark(buf, '"')
        local lcount = vim.api.nvim_buf_line_count(buf)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function(event)
        if vim.b[event.buf].format_on_save then
            lsp_format(event.buf)
        end
    end,
})

vim.keymap.set("n", "<leader>=", function()
    vim.b.format_on_save = not (vim.b.format_on_save ~= false)
    vim.notify("Format on save: " .. (vim.b.format_on_save and "enabled" or "disabled"))
end)

-- User Command

vim.api.nvim_create_user_command("PackUpdate", function()
    vim.pack.update()
end, { desc = "Update Packages" })

vim.api.nvim_create_user_command("PackClean", function()
    local unused = {}
    for _, plugin in ipairs(vim.pack.get()) do
        if not plugin.active then
            table.insert(unused, plugin.spec.name)
        end
    end
    if #unused == 0 then
        vim.notify("No unused plugins.")
        return
    end
    local choice = vim.fn.confirm("Remove unused plugins?", "&Yes\n&No", 2)
    if choice == 1 then
        vim.pack.del(unused)
    end
end, { desc = "Clean unused packages" })

vim.api.nvim_create_user_command("ConflictQF", function()
    local result = vim.system({ "rg", "--vimgrep", "--hidden", "--glob", "!.git/**", "^<<<<<<< ", }, { text = true })
        :wait()
    if result.code ~= 0 and result.code ~= 1 then
        vim.notify(result.stderr, vim.log.levels.ERROR)
        return
    end
    local lines = vim.split(result.stdout, "\n", { trimempty = true })
    local cnt = #lines
    vim.fn.setqflist({}, " ", { title = string.format("Git Conflicts (%d)", cnt), lines = lines })
    vim.cmd("copen")
end, { desc = "Grep all merge conflicts into QFList", })

vim.api.nvim_create_user_command("Fd", function(opts)
    local result = vim.system({ "fd", "--type", "f", "--hidden", "--exclude", ".git", opts.args, }, { text = true })
        :wait()
    if result.code ~= 0 then
        vim.notify(result.stderr, vim.log.levels.ERROR)
        return
    end
    local items = {}
    for path in vim.gsplit(result.stdout, "\n", { trimempty = true }) do
        table.insert(items, { filename = path, lnum = 1, col = 1 })
    end
    vim.fn.setqflist({}, " ", { title = "Fd: " .. opts.args, items = items })
    vim.cmd("copen")
end, { nargs = "+", })

vim.api.nvim_create_user_command("Rg", function(opts)
    local result = vim.system({ "rg", "--vimgrep", "--smart-case", "--hidden", "--glob", "!.git/**", opts.args, },
        { text = true }):wait()
    if result.code ~= 0 and result.code ~= 1 then
        vim.notify(result.stderr, vim.log.levels.ERROR)
        return
    end
    local lines = vim.split(result.stdout, "\n", { trimempty = true })
    vim.fn.setqflist({}, " ", { title = "Rg: " .. opts.args, lines = lines })
    vim.cmd("copen")
end, { nargs = "+", })
