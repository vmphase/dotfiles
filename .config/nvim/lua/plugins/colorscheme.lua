return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      no_italic = true,
      compile = {
        enabled = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-mocha" },
  },
}
