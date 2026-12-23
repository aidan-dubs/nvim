local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
    -- Regular snippets (triggered via completion menu)
}, {
    -- Autosnippets (expand automatically)
    -- s("mk", { t("\\("), i(1), t("\\)") }),
    -- s("dm", { t({ "\\[", "\t" }), i(1), t({ "", "\\]" }) }),
    -- s("am", { t({ "\\begin{align*}", "\t" }), i(1), t({ "", "\\end{align*}" }) }),
    -- s("br", { t("\\left["), i(1), t("\\right]") }),
    -- s("pr", { t("\\left("), i(1), t("\\right)") }),
}
