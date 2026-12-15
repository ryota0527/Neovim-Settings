return {
    "monaqa/dial.nvim",

    keys = {
        {
            "<C-a>",
            "<Plug>(dial-increment)",
            mode = { "n", "x" },
            desc = "Increment",
        },
        {
            "<C-x>",
            "<Plug>(dial-decrement)",
            mode = { "n", "x" },
            desc = "Decrement",
        },
        {
            "g<C-a>",
            "<Plug>(dial-g-increment)",
            mode = { "n", "x" },
            desc = "Increment sequentially",
        },
        {
            "g<C-x>",
            "<Plug>(dial-g-decrement)",
            mode = { "n", "x" },
            desc = "Decrement sequentially",
        },
    },

    config = function()
        local augend = require("dial.augend")

        require("dial.config").augends:register_group({
            default = {
                augend.integer.alias.decimal,
                augend.integer.alias.hex,
                augend.date.alias["%Y/%m/%d"],
                augend.date.alias["%Y-%m-%d"],
                augend.constant.alias.bool,
                augend.constant.new({
                    elements = { "True", "False" },
                    word = true,
                    cyclic = true,
                }),
            },
        })
    end,
}
