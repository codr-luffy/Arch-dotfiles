return {
{ "ellisonleao/gruvbox.nvim", enabled = false },

{
"RRethy/nvim-base16",
lazy = false,
priority = 1000,
config = function()
local colors = dofile(vim.fn.expand("~/.cache/wallust/base16-nvim.lua"))
require("base16-colorscheme").setup(colors)
end,
},

{
"LazyVim/LazyVim",
opts = { colorscheme = "base16-custom" },
},
}
