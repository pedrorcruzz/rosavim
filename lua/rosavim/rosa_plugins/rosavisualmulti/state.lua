--- Session bookkeeping for Rosavisualmulti.
---
--- The cursors themselves are native (Nvim 0.13 multicursor): every extra
--- cursor is an extmark in the "nvim.multicursor" namespace and the primary
--- cursor is the real one. Nvim replays edits at all of them, so this module
--- only tracks what the native engine does not know about: which buffer owns
--- the session and the search pattern the occurrence keys work with.
local M = {}

local api = vim.api

M.ns = api.nvim_create_namespace 'nvim.multicursor'

--- @class RosavmSession
--- @field buf integer
--- @field pattern string|nil Vim regex of the selected occurrence, nil for column sessions
--- @field had_extras boolean True once the session has held more than one cursor
--- @field col integer|nil Column that column sessions (add_down/add_up) keep to

--- @type RosavmSession|nil
local s = nil

--- @return RosavmSession|nil
function M.session()
  if s and api.nvim_buf_is_valid(s.buf) then
    return s
  end
  s = nil
  return nil
end

function M.active()
  local cur = M.session()
  return cur ~= nil and cur.buf == api.nvim_get_current_buf()
end

--- @return RosavmSession
function M.start()
  local buf = api.nvim_get_current_buf()
  if s and s.buf ~= buf then
    M.stop()
  end
  if not s then
    s = { buf = buf, pattern = nil, had_extras = false }
  end
  return s
end

function M.stop()
  local cur = M.session()
  if cur then
    api.nvim_buf_clear_namespace(cur.buf, M.ns, 0, -1)
    vim.b[cur.buf].rosavisualmulti = nil
  end
  s = nil
end

--- Primary cursor as a 0-based (row, col).
function M.primary()
  local c = api.nvim_win_get_cursor(0)
  return c[1] - 1, c[2]
end

function M.set_primary(row, col)
  pcall(api.nvim_win_set_cursor, 0, { row + 1, col })
end

--- Extra cursors in buffer order, as { row, col, id } (0-based).
function M.extras(buf)
  local out = {}
  for _, m in ipairs(api.nvim_buf_get_extmarks(buf or 0, M.ns, 0, -1, {})) do
    out[#out + 1] = { row = m[2], col = m[3], id = m[1] }
  end
  return out
end

--- Add an extra cursor, unless one (or the primary) is already there.
function M.place(buf, row, col)
  local prow, pcol = M.primary()
  if row == prow and col == pcol then
    return false
  end
  if #api.nvim_buf_get_extmarks(buf, M.ns, { row, col }, { row, col }, {}) > 0 then
    return false
  end
  api.nvim_buf_set_extmark(buf, M.ns, row, col, {})
  return true
end

function M.del(buf, id)
  pcall(api.nvim_buf_del_extmark, buf, M.ns, id)
end

--- Cursors in the session, the primary included.
function M.count()
  local cur = M.session()
  if not cur then
    return 0
  end
  return #api.nvim_buf_get_extmarks(cur.buf, M.ns, 0, -1, {}) + 1
end

--- Publish the cursor count for the lualine mode block.
function M.mark()
  local cur = M.session()
  if not cur then
    return
  end
  local n = M.count()
  if n > 1 then
    cur.had_extras = true
  end
  vim.b[cur.buf].rosavisualmulti = n
  pcall(vim.cmd.redrawstatus)
end

return M
