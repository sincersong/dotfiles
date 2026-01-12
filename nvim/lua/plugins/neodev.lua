return {
    "folke/neodev.nvim",
    opts = {
        library = { plugins = { "nvim-dap-ui" }, types = true },
    },
    config = function()
        require("neodev").setup {
            -- 添加这行，覆盖默认的luarc.json
            override = function(root_dir, options) end,
        }
    end,
}
