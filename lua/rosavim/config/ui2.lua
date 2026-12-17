-- Native message and cmdline UI (Nvim 0.13 ui2). Replaces noice.nvim + nui.nvim.
--
-- With cmdheight=0 there is no reserved bottom row: the cmdline overlays the
-- windows while you type, and messages show up in ui2's ephemeral "msg" float
-- for `timeout` ms. `g<` (or <CR> right after a `:` command whose output was
-- collapsed) opens the full message pager.

vim.o.cmdheight = 0

require('vim._core.ui2').enable {
  msg = {
    targets = 'msg',
  },
}

vim.opt.messagesopt = { 'hit-enter', 'history:1000', 'progress:c', 'timeout:3000', 'pager:<CR>' }

-- The noise noice used to route away, now silenced at the source:
--   W  "written" after :w
--   S  search count "[3/12]"
vim.opt.shortmess:append 'WS'
-- "N fewer lines" / "N lines yanked" / "N more lines": only report above this
-- many lines (default 2).
vim.o.report = 9999
