local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
    s("eq", {
        t({ "\\begin{equation}", "    " }),
        i(1),
        t({ "", "    \\label{eq:" }),
        i(2, "name"),
        t({ "}", "\\end{equation}" }),
    }),
}
