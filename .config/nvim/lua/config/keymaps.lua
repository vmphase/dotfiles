-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("i", "jj", "<esc>", { desc = "Exit insert mode" })
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

local term_nav = {
  ["<C-h>"] = "<C-\\><C-n><C-w>h",
  ["<C-j>"] = "<C-\\><C-n><C-w>j",
  ["<C-k>"] = "<C-\\><C-n><C-w>k",
  ["<C-l>"] = "<C-\\><C-n><C-w>l",
}

for lhs, rhs in pairs(term_nav) do
  vim.keymap.set("t", lhs, rhs, { desc = "Move to window from terminal" })
end

if vim.g.neovide then
  local function zoom(factor)
    vim.g.neovide_scale_factor = (vim.g.neovide_scale_factor or 1) * factor
  end

  local modes = { "n", "i", "v", "t" }
  vim.keymap.set(modes, "<C-=>", function()
    zoom(1.1)
  end, { desc = "Zoom in" })
  vim.keymap.set(modes, "<C-+>", function()
    zoom(1.1)
  end, { desc = "Zoom in" })
  vim.keymap.set(modes, "<C-->", function()
    zoom(1 / 1.1)
  end, { desc = "Zoom out" })
  vim.keymap.set(modes, "<C-0>", function()
    vim.g.neovide_scale_factor = 1
  end, { desc = "Reset zoom" })
end
