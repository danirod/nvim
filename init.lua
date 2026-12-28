-- Bootstrap a fennel environment and jump to the actual config
vim.pack.add({
  { src = "https://github.com/rktjmp/hotpot.nvim", version = vim.version.range("^2.0.0") },
}, { confirm = false })
require("hotpot")
require("deezconf")

-- Keybindings
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")
