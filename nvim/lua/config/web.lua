return {
  -- Auto close & rename HTML/JSX tags
  {
    "windowp/nvim-ts-autotag",
    ft = { "html", "jsx", "tsx", "vue", "svelte" },
    opts = {},
  },

  -- Tailwind CSS color preview
  {
    "roobert/tailwindcss-colorizer-cmp.nvim",
    opts = { color_square_width = 2 },
  },

  -- Package.json CSS color preview
  {
    "vuki656/package-info.nvim",
    dependencies = "MunifTanjim/nui.nvim",
    ft = "json",
    opts = { clors = { up_to_date = "#3C4048", outdated = "#fc514e" } },
    keys = {
      { "<leader>ns", "<cmd>lua require('package-info').show()<cr>",    desc = "show pkg version" },
      { "<leader>nu", "<cmd>lua require('package-info').update()<cr>",  desc = "Update package" },
      { "<leader>ni", "<cmd>lua require('package-info').install()<cr>", desc = "Install package" },
    },
  },

  -- Import cost (optional, show bundle size)
  {
    "barret-ruth/import-cost.nvim",
    build = "sh install.sh npm",
    ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
    opts = {}
  },

  -- Emmet for HTML/CSS
  {
    "olrtg/nvim-emmet",
    keys = {
      { "<leader>xe", "<cmd>lua require('nvim-emmet').wrap_with_abbrevation()<cr>", desc = "Emmet wrap" },
    },
  },

  --CSS variables + color highlighting
  {
    "NvChad/nvim-colorizer.lua",
    opts = {
      filetypes = { "css", "scss", "html", "javascript", "typescript", "tsx", "jsx" },
      user_default_options = { tailwind = true, css = true },
    },
  },

  -- Better file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = { visible = true, hide_dotfiles = false },
      },
    },
  },
}
