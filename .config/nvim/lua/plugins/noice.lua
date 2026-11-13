return {
  {
    "folke/noice.nvim",
    opts = {
      cmdline = { view = "cmdline" },
      lsp = { progress = { enabled = false } },
      presets = { command_palette = false },
      routes = {
        {
          filter = {
            event = "msg_show",
            ["not"] = { any = { { error = true }, { warning = true } } },
          },
          opts = { skip = true },
        },
      },
    },
  },
}
