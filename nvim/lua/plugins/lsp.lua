return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tsserver = {},    --typescript/javascript
        tailwindcss = {}, --tailwind
        cssls = {},       --CSS
        htnl = {},        --HTML
        emmet_ls = {
          filetypes = { "html", "css", "scss", "jsx", "tsx" },
        },
        eslint = {
          on_attach = function(_, bufnr)
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = bufnr,
              command = "EslintFixAll",
            })
          end,
        },
      },
    },
  }
}
