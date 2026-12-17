--- Editing at every cursor.
---
--- Keys are handed to Nvim's own multicursor engine, which replays them at
--- each cursor with per-cursor registers and a single undo step. Occurrence
--- sessions edit through `gn` (the match under each cursor), so `c` is `cgn`,
--- `d` is `dgn` and so on.
local M = {}

local api = vim.api
local state = require 'rosavim.rosa_plugins.rosavisualmulti.state'
local cursors = require 'rosavim.rosa_plugins.rosavisualmulti.cursors'

local function termcodes(keys)
  return api.nvim_replace_termcodes(keys, true, false, true)
end
M.termcodes = termcodes

local function restore_search()
  local cur = state.session()
  if cur and cur.pattern then
    vim.fn.setreg('/', cur.pattern)
  end
end

--- Run keys from inside a mapping: they join the mapping's action, which the
--- engine replays at every cursor.
function M.keys(keys)
  restore_search()
  api.nvim_feedkeys(termcodes(keys), 'n', false)
end

--- Run keys from outside a mapping (popup callbacks, the menu). They are fed
--- as typed so the engine treats them as a fresh user action and cascades it.
--- `raw` is inserted verbatim between `before` and `after` (user text).
function M.typed(before, raw, after)
  M.feed(termcodes(before or '') .. (raw or '') .. termcodes(after or ''))
end

--- Same as typed(), for a string whose key codes are already translated.
function M.feed(str)
  restore_search()
  api.nvim_feedkeys(str, 'nt', false)
end

function M.has_pattern()
  local cur = state.session()
  return cur ~= nil and cur.pattern ~= nil
end

--- Text of the occurrence under the primary cursor, '' if none.
function M.primary_text()
  local cur = state.session()
  if not cur or not cur.pattern then
    return ''
  end
  local row, col = state.primary()
  local ok, found = pcall(vim.fn.matchbufline, cur.buf, cur.pattern, row + 1, row + 1)
  if not ok then
    return ''
  end
  for _, m in ipairs(found) do
    if m.byteidx == col then
      return m.text
    end
  end
  return ''
end

local function pad(buf, row, col, amount)
  api.nvim_buf_set_text(buf, row, col, row, col, { string.rep(' ', amount) })
end

--- Insert spaces so that the given spots (one per cursor) line up on the same
--- byte column. Rightmost spots go first so earlier columns stay valid.
local function pad_to_column(buf, spots)
  local target = 0
  for _, spot in ipairs(spots) do
    target = math.max(target, spot.col)
  end
  table.sort(spots, function(a, b)
    if a.row ~= b.row then
      return a.row > b.row
    end
    return a.col > b.col
  end)
  local primary_shift = 0
  local first = true
  for _, spot in ipairs(spots) do
    local gap = target - spot.col
    if gap > 0 then
      if not first then
        pcall(vim.cmd, 'undojoin')
      end
      first = false
      pcall(pad, buf, spot.row, spot.col, gap)
      if spot.primary then
        primary_shift = gap
      end
    end
  end
  return primary_shift
end

--- Line every cursor up on the rightmost cursor's column.
function M.align()
  local cur = state.session()
  if not cur then
    return
  end
  local prow, pcol = state.primary()
  local shift = pad_to_column(cur.buf, cursors.positions())
  state.set_primary(prow, pcol + shift)
end

--- Line up the first `ch` at or after each cursor.
function M.align_char(ch)
  local cur = state.session()
  if not cur or ch == '' then
    return
  end
  local spots = {}
  for _, p in ipairs(cursors.positions()) do
    local text = api.nvim_buf_get_lines(cur.buf, p.row, p.row + 1, false)[1] or ''
    local at = text:find(ch, p.col + 1, true)
    if at then
      spots[#spots + 1] = { row = p.row, col = at - 1 }
    end
  end
  local prow, pcol = state.primary()
  pad_to_column(cur.buf, spots)
  state.set_primary(prow, pcol)
end

return M
