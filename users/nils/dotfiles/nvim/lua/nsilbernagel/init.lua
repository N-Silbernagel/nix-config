require("nsilbernagel.lazy_init")
require("nsilbernagel.set")

-- Detect theme on focus. Inspired by https://blog.tymek.dev/automatically-changing-theme-in-the-terminal/
vim.api.nvim_create_autocmd("FocusGained", {
  callback = require("nsilbernagel.theme").update,
})

-- pretty statusline
require('lualine').setup()
