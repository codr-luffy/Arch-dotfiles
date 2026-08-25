-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
----Auto save with  2 second delay
vim.opt.updatetime = 1500 --1.5 seconds

vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.bo.buftype == '' and vim.fn.expand('%') ~= "" then
      vim.defer_fn(function()
        vim.cmd("silent! write")
      end, 2000)
    end
  end,
})
