local helpers = require("utils.snippets.helpers")

local typst_utils = {}
typst_utils.in_math = helpers.in_node("math", { "string", "code" })
typst_utils.in_text = helpers.in_node({ "content", "string" }, { "math", "code" })

return typst_utils
