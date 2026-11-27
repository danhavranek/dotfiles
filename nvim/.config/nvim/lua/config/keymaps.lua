-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>fy", function()
  local text = string.format("%s:%d", vim.fn.expand("%:."), vim.fn.line("."))
  vim.fn.setreg("+", text)
  vim.notify("Copied: " .. text)
end, { desc = "Copy file path + line number" })
