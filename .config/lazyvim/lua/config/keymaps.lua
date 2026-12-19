-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Delete a character with 'x' without polluting the unnamed register
vim.keymap.set("n", "x", '"_x')

-- Paste over a visual selection without overwriting what you previously yanked
vim.keymap.set("x", "p", '"_dP')
