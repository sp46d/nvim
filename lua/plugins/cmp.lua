-- return {
--     {
--         "hrsh7th/nvim-cmp",
--         dependencies = {
--             "hrsh7th/cmp-nvim-lsp",
--             "L3MON4D3/LuaSnip",
--             "saadparwaiz1/cmp_luasnip",
--         },
--         config = function()
--             local cmp = require("cmp")
--             cmp.setup({
--                 snippet = {
--                     expand = function(args)
--                         require("luasnip").lsp_expand(args.body)
--                     end,
--                 },
--                 completion = {
--                     keyword_length = 2,
--                 },
--                 mapping = cmp.mapping.preset.insert({
--                     ["<C-Space>"] = cmp.mapping.complete(),
--                     ["<CR>"] = cmp.mapping.confirm({
--                         select = true,
--                     }),
--                 }),
--                 sources = {
--                     { name = "nvim_lsp", max_item_count = 10 },
--                     { name = "luasnip", max_item_count = 5 },
--                 },
--             })
--         end,
--     },
-- }
return {
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                completion = {
                    keyword_length = 2,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"] = cmp.mapping.confirm({
                        select = true,
                    }),
                    -- Jump forward to the next function argument placeholder
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    -- Jump backward to the previous function argument placeholder
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = {
                    { name = "nvim_lsp", max_item_count = 10 },
                    { name = "luasnip", max_item_count = 5 },
                },
            })
        end,
    },
}
