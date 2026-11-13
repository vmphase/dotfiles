return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local function not_terminal()
        return vim.bo.buftype ~= "terminal"
      end

      opts.sections.lualine_c = {
        {
          "filetype",
          icon_only = true,
          separator = "",
          padding = { left = 1, right = 0 },
          cond = not_terminal,
        },
        { LazyVim.lualine.pretty_path(), separator = "", cond = not_terminal },
      }

      opts.sections.lualine_x = {
        { "lsp_status", icon = "LSP:" },
        "encoding",
        "location",
      }
      opts.sections.lualine_y = {}
    end,
  },
}
