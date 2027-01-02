-- Mason (must be set up first)
require("mason").setup()

require("mason-tool-installer").setup({
    ensure_installed = {
        "phpstan",
        "shfmt",
        "sql-formatter",
        "stylua",
    },
    auto_update = false,
    run_on_start = true,
    start_delay = 3000,
    debounce_hours = 5,
})

-- LSP Signature
require("lsp_signature").setup({
    hint_enable = false,
})

-- Autocompletion
local cmp = require("cmp")
local luasnip = require("luasnip")

-- Tab: next menu item, expand/jump snippet, or open the menu after a word
local supertab = cmp.mapping(function(fallback)
    local col = vim.fn.col(".") - 1
    if cmp.visible() then
        cmp.select_next_item()
    elseif luasnip.expand_or_locally_jumpable() then
        luasnip.expand_or_jump()
    elseif col == 0 or vim.fn.getline("."):sub(col, col):match("%s") then
        fallback()
    else
        cmp.complete()
    end
end, { "i", "s" })

local shift_supertab = cmp.mapping(function(fallback)
    if cmp.visible() then
        cmp.select_prev_item()
    elseif luasnip.locally_jumpable(-1) then
        luasnip.jump(-1)
    else
        fallback()
    end
end, { "i", "s" })

cmp.setup({
    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
    },
    mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-u>"] = cmp.mapping.scroll_docs(-4),
        ["<C-d>"] = cmp.mapping.scroll_docs(4),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<Tab>"] = supertab,
        ["<S-Tab>"] = shift_supertab,
    }),
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
})

-- LSP Configuration
vim.opt.signcolumn = "yes"

vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- K and the gr* mappings (grr, grn, gra, ...) are Neovim defaults
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
    callback = function(event)
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc, nowait = true })
        end
        local function format()
            vim.lsp.buf.format({ async = true })
        end

        map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
        map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
        map("n", "go", vim.lsp.buf.type_definition, "Go to type definition")
        map("n", "gs", vim.lsp.buf.signature_help, "Show function signature")
        map("n", "<F2>", vim.lsp.buf.rename, "Rename symbol")
        map({ "n", "x" }, "<F3>", format, "Format file or selection")
        map("n", "<F4>", vim.lsp.buf.code_action, "Execute code action")
    end,
})

-- Installed servers are enabled automatically
require("mason-lspconfig").setup({
    ensure_installed = {
        "gopls",
        "intelephense",
        "lua_ls",
        "vimls",
        "vue_ls",
        "ts_ls",
    },
})

-- Vue and TypeScript configuration
local vue_language_server_path = vim.fn.expand("$MASON/packages")
    .. "/vue-language-server"
    .. "/node_modules/@vue/language-server"
local tsserver_filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" }
local vue_plugin = {
    name = "@vue/typescript-plugin",
    location = vue_language_server_path,
    languages = { "vue" },
    configNamespace = "typescript",
}
local ts_ls_config = {
    init_options = {
        plugins = {
            vue_plugin,
        },
    },
    filetypes = tsserver_filetypes,
}
local vue_ls_config = {}

vim.lsp.config("vue_ls", vue_ls_config)
vim.lsp.config("ts_ls", ts_ls_config)
vim.lsp.enable({ "ts_ls", "vue_ls" })

-- Gdscript LSP (uses new vim.lsp API)
vim.lsp.config("gdscript", {
    cmd = { "nc", "localhost", "6005" },
    root_markers = { "project.godot" },
})
vim.lsp.enable("gdscript")

-- None-ls (null-ls)
local null_ls = require("null-ls")
null_ls.setup({
    temp_dir = "/tmp",
    sources = {
        null_ls.builtins.formatting.sql_formatter,
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.shfmt,
        null_ls.builtins.diagnostics.phpstan,
    },
})

vim.keymap.set("n", "<leader>F", function()
    vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })
