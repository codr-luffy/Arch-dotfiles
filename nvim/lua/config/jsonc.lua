return {
"neovim/nvim-lspconfig",
opts = {
servers = {
jsonls = {
filetypes = { "json", "jsonc" },
on_attach = function(client, bufnr)
if vim.bo[bufnr].filetype == "jsonc" then
client.server_capabilities.diagnosticProvider = false
end
end,
},
},
},
}
