return {
  "folke/noice.nvim",
  opts = {
    -- Noice can suppress repeated command output on Neovim 0.12.
    messages = { enabled = vim.fn.has("nvim-0.12") == 0 },
  },
}
