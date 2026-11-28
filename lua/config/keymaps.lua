-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Reopen the Snacks dashboard (the startup screen) from anywhere.
-- <leader> is "," in this config, so the actual keys are ,D.
vim.keymap.set("n", "<leader>D", function()
  Snacks.dashboard()
end, { desc = "Dashboard" })
