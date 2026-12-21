-- show line numbers
vim.opt.number = true
-- dont show them as relative to current line
vim.opt.relativenumber = false

-- list characters (for spaces and tabs)
vim.opt.list = true

-- 2 & 3. pick the glyphs
vim.opt.listchars = {
  tab = "──",
  space = "·",               -- plain spaces
  trail = "•",               -- trailing spaces (optional but handy)
  extends = "⟩",
  precedes = "⟨",
}
