return {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    build = "make install_jsregexp",

    config = function()
        local ls = require("luasnip")

        ls.setup({
            history = true,
            update_events = "TextChanged,TextChangedI",
        })

        require("luasnip.loaders.from_lua").lazy_load({
            paths = {
                vim.fn.stdpath("config") .. "/lua/snippets",
            },
        })
    end,

    keys = {
        {
            "<C-k>",
            function()
                local ls = require("luasnip")
                if ls.expand_or_jumpable() then
                    ls.expand_or_jump()
                end
            end,
            mode = { "i", "s" },
        },
        {
            "<C-j>",
            function()
                local ls = require("luasnip")
                if ls.jumpable(-1) then
                    ls.jump(-1)
                end
            end,
            mode = { "i", "s" },
        },
    },
}
