return {
    {
        -- "catppuccin/nvim",
        -- name = "catppuccin",
        -- lazy = false,
        -- priority = 1000,
        -- opts = {
        --     flavour = "macchiato",
        -- },
        -- config = function(_, opts)
        --     require("catppuccin").setup(opts)
        --     vim.cmd.colorscheme("catppuccin")
        -- end,
        "EdenEast/nightfox.nvim",
        name = "nightfox",
        lazy = false,
        priority = 1000,
        opts = {
            flavour = "nightfox",
        },
        config = function(_, opts)
            require("nightfox").setup(opts)
            vim.cmd.colorscheme("nordfox")
        end,

    },
}
