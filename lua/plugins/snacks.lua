-- Only the snacks.nvim settings that differ from LazyVim.
-- LazyVim already enables bigfile, dashboard, notifier, quickfile, statuscolumn and words, and maps most
-- Snacks features in `lazyvim/config/keymaps.lua` (toggles, git, terminal, buffers). Check there before adding keys.
local dashboard_width = 40
local dashboard_rule = { "~  " .. string.rep("-", dashboard_width - 3), hl = "RetroDashboardRule" }

return {
  "folke/snacks.nvim",
  ---@type snacks.Config
  opts = {
    dashboard = {
      width = dashboard_width,
      formats = {
        icon = function(item)
          return {
            { "~  > ", hl = "RetroDashboardRule" },
            { item.key and ("[%s]"):format(item.key) or "", hl = "RetroDashboardKey" },
          }
        end,
        key = { "" }, -- The key is shown before the description.
        desc = { "%s", hl = "RetroDashboardText" },
      },
      sections = {
        { text = dashboard_rule },
        { text = { { "~  ", hl = "RetroDashboardRule" }, { "N E O V I M", hl = "RetroDashboardTitle" } } },
        { text = dashboard_rule, padding = 1 },
        { section = "keys", padding = 1 },
        { text = dashboard_rule },
        { text = { { "   :", hl = "RetroDashboardText" }, { "_", hl = "RetroDashboardTitle" } }, padding = 1 },
        { section = "startup", icon = "" },
      },
    },
    styles = {
      dashboard = {
        wo = {
          cursorline = true,
          cursorlineopt = "line",
          winhighlight = table.concat({
            "Normal:RetroDashboardScreen",
            "NormalFloat:RetroDashboardScreen",
            "CursorLine:RetroDashboardSelected",
            "SnacksDashboardFooter:RetroDashboardRule",
            "SnacksDashboardSpecial:RetroDashboardText",
          }, ","),
        },
      },
      notification = {
        wo = { wrap = true }, -- Wrap notifications
      },
    },
  },
  keys = {
    {
      "<leader>gJ",
      function()
        Snacks.lazygit.log()
      end,
      desc = "Lazygit Log (cwd)",
    },
    {
      -- Global on purpose: LazyVim only maps this when an LSP server supports file renames.
      "<leader>cR",
      function()
        Snacks.rename.rename_file()
      end,
      desc = "Rename File",
    },
    {
      "<leader>N",
      desc = "Neovim News",
      function()
        Snacks.win({
          file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
          width = 0.6,
          height = 0.6,
          wo = {
            spell = false,
            wrap = false,
            signcolumn = "yes",
            statuscolumn = " ",
            conceallevel = 3,
          },
        })
      end,
    },
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "SnacksDashboardUpdatePre",
      once = true,
      callback = function()
        Snacks.util.set_hl({
          Screen = { fg = "#ffd18d", bg = "#21150c" },
          Title = { fg = "#ffd18d", bold = true },
          Text = { fg = "#ffd18d" },
          Key = { fg = "#ffe4b7", bold = true },
          Rule = { fg = "#b98a56" },
          Selected = { bg = "#654322" },
        }, { prefix = "RetroDashboard" })
      end,
    })
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        -- Setup some globals for debugging (lazy-loaded)
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end
        vim.print = _G.dd -- Override print to use snacks for `:=` command
      end,
    })
  end,
}
