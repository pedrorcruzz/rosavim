--- Buffer-local keys while a session is active.
---
--- Placement keys are always on. The occurrence keys (`c`, `d`, `y`, case
--- changes...) only exist in sessions started from a word or selection; in
--- column sessions those keys stay native, so `cw`, `dd`, `y$` and friends
--- run at every cursor as usual. `i`, `I`, `A`, `.` and `@` are never mapped:
--- the native engine already replays them at each cursor.
local M = {}

local state = require 'rosavim.rosa_plugins.rosavisualmulti.state'
local cursors = require 'rosavim.rosa_plugins.rosavisualmulti.cursors'
local edit = require 'rosavim.rosa_plugins.rosavisualmulti.edit'

local function stop()
  require('rosavim.rosa_plugins.rosavisualmulti').stop()
end

local function keys(seq)
  return function()
    edit.keys(seq)
  end
end

M.keys = {
  { 'n', 'next occurrence', cursors.next_occurrence, pattern = true },
  { 'N', 'previous occurrence', cursors.prev_occurrence, pattern = true },
  { 'q', 'skip and take next', cursors.skip, pattern = true },
  { 'Q', 'remove cursor', cursors.remove_current },
  { ']', 'next cursor', cursors.goto_next },
  { '[', 'previous cursor', cursors.goto_prev },
  { '<C-n>', 'add next occurrence', cursors.find_under },
  { '<C-Down>', 'cursor down', cursors.add_down },
  { '<C-Up>', 'cursor up', cursors.add_up },
  { '<Esc>', 'exit', stop },

  { 'a', 'insert after selection', keys 'gn<Esc>a', pattern = true },
  { 'c', 'change selection', keys 'cgn', pattern = true },
  { 'd', 'delete selection', keys 'dgn', pattern = true },
  { 'x', 'delete selection', keys 'dgn', pattern = true },
  { 'y', 'yank selection', keys 'ygn', pattern = true },
  { 'p', 'paste over selection', keys 'gnp', pattern = true },
  { 'P', 'paste before selection', keys 'P', pattern = true },
  { 'D', 'delete lines', keys 'dd', pattern = true },
  { 'gu', 'lowercase', keys 'gugn', pattern = true },
  { 'gU', 'uppercase', keys 'gUgn', pattern = true },
  { '~', 'toggle case', keys 'g~gn', pattern = true },
}

local active = nil -- { buf, lhs[] }

local function after(fn)
  return function()
    if not state.active() then
      return
    end
    fn()
    require('rosavim.rosa_plugins.rosavisualmulti').refresh()
  end
end

function M.attach()
  local cur = state.session()
  if not cur then
    return
  end
  local want = cur.pattern ~= nil
  if active and active.buf == cur.buf and active.pattern == want then
    return
  end
  M.detach()
  active = { buf = cur.buf, pattern = want, lhs = {} }
  for _, k in ipairs(M.keys) do
    if want or not k.pattern then
      vim.keymap.set('n', k[1], after(k[3]), { buffer = cur.buf, nowait = true, desc = 'Rosavisualmulti: ' .. k[2] })
      table.insert(active.lhs, k[1])
    end
  end
end

function M.detach()
  if not active then
    return
  end
  if vim.api.nvim_buf_is_valid(active.buf) then
    for _, lhs in ipairs(active.lhs) do
      pcall(vim.keymap.del, 'n', lhs, { buffer = active.buf })
    end
  end
  active = nil
end

return M
