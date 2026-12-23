return {
  {
    "folke/snacks.nvim",
    opts = {
      indent = { enabled = false },
      picker = {
        sources = {
          explorer = { hidden = true, ignored = true, layout = { hidden = { "input" } } },
          files = { hidden = true, ignored = true },
        },
      },
      dashboard = {
        preset = {
          keys = {
            { key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            {
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = { { section = "keys", gap = 1 } },
      },
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
          hide_hidden = false,
        },
      },
    },
  },
}
