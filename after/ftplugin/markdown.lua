-- Prose wraps at the window edge on word boundaries instead of scrolling sideways.
vim.opt_local.wrap = true
vim.opt_local.linebreak = true

-- Keep lines to 80 characters: typing past the limit breaks the line at the last space.
-- Reflow an existing paragraph with `gqip`, or a whole file with `gggqG`.
vim.opt_local.textwidth = 80

-- Move by screen line, so long wrapped paragraphs are easy to navigate.
vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { buffer = true, expr = true, silent = true })
vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { buffer = true, expr = true, silent = true })
