local groups = {
"Normal",
"NormalNC",
"NormalFloat",
"FloatBorder",
"SignColumn",
"LineNr",
"CursorLineNr",
"EndOfBuffer",
"MsgArea",
"TelescopeNormal",
"TelescopeBorder",
"NeoTreeNormal",
"NeoTreeNormalNC",
"WinSeparator",
"Pmenu",
"PmenuSel",
}

vim.api.nvim_create_autocmd("ColorScheme", {
pattern = "*",
callback = function()
for _, group in ipairs(groups) do
vim.api.nvim_set_hl(0, group, { bg = "none" })
end
end,
})

-- trigger once for already-loaded colorscheme
vim.cmd("doautocmd ColorScheme")
