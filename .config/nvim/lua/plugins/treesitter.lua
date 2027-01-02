-- nvim-treesitter main branch (rewritten for neovim 0.12+)
-- Install parsers (runs async, won't block startup)
require("nvim-treesitter").install({
    "bash",
    "css",
    "go",
    "html",
    "javascript",
    "json",
    "lua",
    "php",
    "query",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "vue",
    "xml",
    "yaml",
})

-- Enable treesitter features via autocommand
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        -- Keep the built-in indent for languages without a parser or indent queries
        local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
        if pcall(vim.treesitter.start) and vim.treesitter.query.get(lang, "indents") then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
