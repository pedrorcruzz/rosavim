--- Rosavisualmulti: multi-cursor front-end on top of Nvim's native multicursor.
---
--- This plugin decides where cursors go (word occurrences, columns, regex,
--- Visual selections) and offers the menu and popups; the native engine does
--- all the editing, so any normal command, operator, insert session, `.` or
--- macro runs at every cursor and lands in one undo step.
local M = {}

local api = vim.api
local state = require 'rosavim.rosa_plugins.rosavisualmulti.state'
local cursors = require 'rosavim.rosa_plugins.rosavisualmulti.cursors'
local maps = require 'rosavim.rosa_plugins.rosavisualmulti.maps'

local group = api.nvim_create_augroup('Rosavisualmulti', { clear = true })
local watching = false

--- Keep the count and keymaps in sync with the native engine. Cursors can
--- vanish without us (CTRL-L, cursors merging at the same spot), so each
--- user action checks whether the session is still alive.
local function watch()
  if watching then
    return
  end
  watching = true
  api.nvim_create_autocmd('CmdAtom', {
    group = group,
    callback = function()
      local cur = state.session()
      if not cur then
        watching = false
        return true
      end
      if not state.active() then
        return
      end
      if cur.had_extras and state.count() <= 1 then
        M.stop()
        watching = false
        return true
      end
      state.mark()
    end,
  })
end

local function refresh()
  if not state.session() then
    M.stop()
    return
  end
  maps.attach()
  state.mark()
  watch()
end

function M.stop()
  maps.detach()
  state.stop()
  pcall(vim.cmd.redrawstatus)
end

function M.active()
  return state.active()
end

function M.count()
  return state.count()
end

local function action(fn)
  return function(...)
    fn(...)
    refresh()
  end
end

M.find_under = action(cursors.find_under)
M.select_all = action(cursors.select_all)
M.add_down = action(cursors.add_down)
M.add_up = action(cursors.add_up)
M.from_visual = action(cursors.from_visual)
M.from_regex = action(cursors.from_regex)
M.refresh = refresh

function M.menu()
  require('rosavim.rosa_plugins.rosavisualmulti.ui').menu()
end

function M.rename()
  require('rosavim.rosa_plugins.rosavisualmulti.ui').rename()
end

function M.setup()
  api.nvim_create_autocmd('BufEnter', {
    group = group,
    callback = function(ev)
      local cur = state.session()
      if not cur or ev.buf == cur.buf or vim.bo[ev.buf].buftype ~= '' then
        return
      end
      M.stop()
    end,
  })
end

return M
