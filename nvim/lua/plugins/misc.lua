-- Standalone plugins with less than 10 lines of config go here
return {
    {
        -- autoclose tags
        "windwp/nvim-ts-autotag",
    },
    {
        -- detect tabstop and shiftwidth automatically
        "tpope/vim-sleuth",
    },
    {
        -- Powerful Git integration for Vim
        "tpope/vim-fugitive",
    },
    {
        -- GitHub integration for vim-fugitive
        "tpope/vim-rhubarb",
    },
    {
        -- Hints keybinds
        "folke/which-key.nvim",
        opts = {
            delay = 500,
            -- win = {
            --   border = {
            --     { '┌', 'FloatBorder' },
            --     { '─', 'FloatBorder' },
            --     { '┐', 'FloatBorder' },
            --     { '│', 'FloatBorder' },
            --     { '┘', 'FloatBorder' },
            --     { '─', 'FloatBorder' },
            --     { '└', 'FloatBorder' },
            --     { '│', 'FloatBorder' },
            --   },
            -- },
        },
    },
    {
        -- Autoclose parentheses, brackets, quotes, etc.
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
        opts = {},
    },
    {
        -- Highlight todo, notes, etc in comments
        "folke/todo-comments.nvim",
        event = "VimEnter",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            signs = false,
            highlight = {
                pattern = [[.*(KEYWORDS).*]], -- 匹配任何包含关键字的行
                comments_only = true, -- 限制只在注释中
            },
            search = {
                pattern = [[\b(KEYWORDS)(:|\(|\[|\s)*]], -- 修改默认模式
            },
        },
    },
    {
        -- high-performance color highlighter
        "norcalli/nvim-colorizer.lua",
        config = function()
            require("colorizer").setup()
        end,
    },
}
