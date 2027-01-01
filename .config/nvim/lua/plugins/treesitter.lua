-- nvim-treesitter main branch (rewritten for neovim 0.12+)
-- Install parsers (runs async, won't block startup)
require("nvim-treesitter").install({ "lua", "vim", "vimdoc", "query", "javascript", "html", "php", "vue", "yaml", "xml" })

-- Enable treesitter features via autocommand
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        -- Keep the built-in indent for filetypes without a parser
        if pcall(vim.treesitter.start) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
