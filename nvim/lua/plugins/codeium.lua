return {
"Exafunction/codeium.vim",
event = "BufEnter",
config = function()
-- Tab se accept karo suggestion
vim.keymap.set("i", "<Tab>", function()
return vim.fn["codeium#Accept"]()
end, { expr = true, silent = true })

-- Next suggestion
vim.keymap.set("i", "<M-]>", function()
return vim.fn["codeium#CycleCompletions"](1)
end, { expr = true, silent = true })

-- Previous suggestion
vim.keymap.set("i", "<M-[>", function()
return vim.fn["codeium#CycleCompletions"](-1)
end, { expr = true, silent = true })

-- Suggestion clear karo
vim.keymap.set("i", "<M-x>", function()
return vim.fn["codeium#Clear"]()
end, { expr = true, silent = true })
end,
}
