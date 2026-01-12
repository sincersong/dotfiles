return {
    "nvim-treesitter/nvim-treesitter",
    version = ">=0.9.0", -- 关键点1：明确版本要求
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter.configs").setup {
            ensure_installed = {
                "lua",
                "c",
                "python",
                "vimdoc",
                "vim",
                "dockerfile",
                "json",
                "gitignore",
                "yaml",
                "make",
                "cmake",
                "markdown",
                "markdown_inline",
                "bash",
                "rust",
            },
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
            incremental_selection = { enable = true },
        }
    end,
    -- 关键点2：将配置表独立到 `opts` 中
    opts = {
        ensure_installed = {
            "lua",
            "c",
            "python",
            "vimdoc",
            "vim",
            "dockerfile",
            "json",
            "gitignore",
            "yaml",
            "make",
            "cmake",
            "markdown",
            "markdown_inline",
            "bash",
            "rust",
        },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        incremental_selection = { enable = true },
    },
}
