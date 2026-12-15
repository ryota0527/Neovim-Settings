local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep

return {
    s("sub", {
        t("subroutine "),
        i(1, "name"),
        t("("),
        i(2, "args"),
        t({ ")", "    implicit none", "", "    " }),
        i(0),
        t({ "", "end subroutine " }),
        rep(1),
    }),
}
