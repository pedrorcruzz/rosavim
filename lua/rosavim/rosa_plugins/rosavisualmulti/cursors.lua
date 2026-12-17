--- Cursor placement. Everything here only moves the primary cursor and adds or
--- removes native multicursor extmarks; editing is left to Nvim itself.
local M = {}

local api = vim.api
local state = require 'rosavim.rosa_plugins.rosavisualmulti.state'

--- Word under (or right after) the cursor: row, start col, end col (exclusive), text.
local function word_under_cursor()
  local row, col = state.primary()
  local text = api.nvim_get_current_line()
  if text == '' then
    return nil
  end
  local i = col + 1
  if not text:sub(i, i):match '[%w_]' then
    while i <= #text and not text:sub(i, i):match '[%w_]' do
      i = i + 1
    end
    if i > #text then
      return nil
    end
  end
  local s, e = i, i
  while s > 1 and text:sub(s - 1, s - 1):match '[%w_]' do
    s = s - 1
  end
  while e < #text and text:sub(e + 1, e + 1):match '[%w_]' do
    e = e + 1
  end
  return row, s - 1, e, text:sub(s, e)
end

local function literal(text)
  return '\\V' .. vim.fn.escape(text, '\\')
end

--- Make `pattern` the session pattern and the last search, so `gn`-based keys
--- act on the occurrence at each cursor and 'hlsearch' shows every match.
local function use_pattern(cur, pattern)
  cur.pattern = pattern
  vim.fn.setreg('/', pattern)
  vim.v.hlsearch = 1
end

--- All matches of the session pattern, as 0-based { row, col } in buffer order.
local function occurrences(cur)
  local out = {}
  local ok, found = pcall(vim.fn.matchbufline, cur.buf, cur.pattern, 1, '$')
  if not ok then
    return out
  end
  for _, m in ipairs(found) do
    out[#out + 1] = { row = m.lnum - 1, col = m.byteidx }
  end
  return out
end

local function taken_set(cur)
  local taken = {}
  for _, e in ipairs(state.extras(cur.buf)) do
    taken[e.row .. ':' .. e.col] = true
  end
  local prow, pcol = state.primary()
  taken[prow .. ':' .. pcol] = true
  return taken
end

--- First free occurrence after (dir=1) or before (dir=-1) the primary, wrapping.
local function free_occurrence(cur, dir)
  local all = occurrences(cur)
  local taken = taken_set(cur)
  local prow, pcol = state.primary()
  local function after(m)
    if dir > 0 then
      return m.row > prow or (m.row == prow and m.col > pcol)
    end
    return m.row < prow or (m.row == prow and m.col < pcol)
  end
  local first, from, to = nil, 1, #all
  if dir < 0 then
    from, to = #all, 1
  end
  for i = from, to, dir do
    local m = all[i]
    if not taken[m.row .. ':' .. m.col] then
      if after(m) then
        return m
      end
      first = first or m
    end
  end
  return first
end

local function start_from_word()
  local row, scol, _, word = word_under_cursor()
  if not word then
    return nil
  end
  local cur = state.start()
  use_pattern(cur, '\\V\\<' .. vim.fn.escape(word, '\\') .. '\\>')
  state.set_primary(row, scol)
  return cur
end

--- Add a cursor on the next (dir=1) or previous (dir=-1) occurrence: the
--- current position keeps a cursor and the primary jumps ahead.
function M.add_occurrence(dir)
  local cur = state.session()
  if not cur or not cur.pattern then
    return
  end
  vim.fn.setreg('/', cur.pattern)
  local pick = free_occurrence(cur, dir)
  if not pick then
    return
  end
  local prow, pcol = state.primary()
  api.nvim_buf_set_extmark(cur.buf, state.ns, prow, pcol, {})
  state.set_primary(pick.row, pick.col)
end

function M.next_occurrence()
  M.add_occurrence(1)
end

function M.prev_occurrence()
  M.add_occurrence(-1)
end

--- First press selects the word under the cursor, every next press adds the
--- next occurrence.
function M.find_under()
  local cur = state.session()
  if cur and cur.pattern and state.active() then
    M.add_occurrence(1)
    return
  end
  start_from_word()
end

function M.select_all()
  local cur = state.session()
  if not (cur and cur.pattern and state.active()) then
    cur = start_from_word()
    if not cur then
      return
    end
  end
  for _, m in ipairs(occurrences(cur)) do
    state.place(cur.buf, m.row, m.col)
  end
end

function M.from_regex(pattern)
  if not pattern or pattern == '' then
    return
  end
  local cur = state.start()
  local prev = cur.pattern
  cur.pattern = pattern
  local all = occurrences(cur)
  if #all == 0 then
    cur.pattern = prev
    pcall(function()
      Snacks.notify.warn('No match for ' .. pattern, { title = 'Rosavisualmulti' })
    end)
    if state.count() <= 1 and not prev then
      state.stop()
    end
    return
  end
  use_pattern(cur, pattern)
  if state.count() <= 1 then
    -- Fresh session: the primary takes the first match from the cursor on.
    local prow, pcol = state.primary()
    local first = all[1]
    for _, m in ipairs(all) do
      if m.row > prow or (m.row == prow and m.col >= pcol) then
        first = m
        break
      end
    end
    state.set_primary(first.row, first.col)
  end
  for _, m in ipairs(all) do
    state.place(cur.buf, m.row, m.col)
  end
end

--- Column cursors: keep a cursor where the primary is and move the primary
--- one line past the outermost cursor in that direction.
local function vertical(step)
  local cur = state.start()
  local prow, pcol = state.primary()
  cur.col = cur.col or pcol
  local edge = prow
  for _, e in ipairs(state.extras(cur.buf)) do
    if (step > 0 and e.row > edge) or (step < 0 and e.row < edge) then
      edge = e.row
    end
  end
  local target = edge + step
  if target < 0 or target >= api.nvim_buf_line_count(cur.buf) then
    return
  end
  api.nvim_buf_set_extmark(cur.buf, state.ns, prow, pcol, {})
  local len = #(api.nvim_buf_get_lines(cur.buf, target, target + 1, false)[1] or '')
  state.set_primary(target, math.max(0, math.min(cur.col, len - 1)))
end

function M.add_down()
  vertical(1)
end

function M.add_up()
  vertical(-1)
end

--- From Visual mode: a single-line selection becomes the occurrence pattern
--- (literal text); a multi-line one puts a cursor on every line at the
--- selection's left column.
function M.from_visual()
  local mode = vim.fn.mode()
  local vpos, cpos = vim.fn.getpos 'v', vim.fn.getpos '.'
  local region = vim.fn.getregion(vpos, cpos, { type = mode })
  api.nvim_feedkeys(api.nvim_replace_termcodes('<Esc>', true, false, true), 'nx', false)

  local srow, erow = vpos[2] - 1, cpos[2] - 1
  local scol, ecol = vpos[3] - 1, cpos[3] - 1
  if srow > erow or (srow == erow and scol > ecol) then
    srow, erow, scol, ecol = erow, srow, ecol, scol
  end

  if srow == erow and mode ~= 'V' then
    local text = region[1] or ''
    if text == '' then
      return
    end
    local cur = state.start()
    use_pattern(cur, literal(text))
    state.set_primary(srow, scol)
    return
  end

  local cur = state.start()
  local col = math.min(scol, ecol)
  if mode == 'V' then
    col = 0
  end
  cur.col = col
  for row = srow, erow - 1 do
    local len = #(api.nvim_buf_get_lines(cur.buf, row, row + 1, false)[1] or '')
    state.place(cur.buf, row, math.max(0, math.min(col, len - 1)))
  end
  local len = #(api.nvim_buf_get_lines(cur.buf, erow, erow + 1, false)[1] or '')
  state.set_primary(erow, math.max(0, math.min(col, len - 1)))
end

--- Extra cursors in order, starting after (dir=1) or before (dir=-1) the primary.
local function neighbour(cur, dir)
  local extras = state.extras(cur.buf)
  if #extras == 0 then
    return nil
  end
  local prow, pcol = state.primary()
  if dir > 0 then
    for _, e in ipairs(extras) do
      if e.row > prow or (e.row == prow and e.col > pcol) then
        return e
      end
    end
    return extras[1]
  end
  for i = #extras, 1, -1 do
    local e = extras[i]
    if e.row < prow or (e.row == prow and e.col < pcol) then
      return e
    end
  end
  return extras[#extras]
end

--- Move the primary to the next/previous cursor without changing the set.
local function rotate(dir)
  local cur = state.session()
  if not cur then
    return
  end
  local target = neighbour(cur, dir)
  if not target then
    return
  end
  local prow, pcol = state.primary()
  state.del(cur.buf, target.id)
  api.nvim_buf_set_extmark(cur.buf, state.ns, prow, pcol, {})
  state.set_primary(target.row, target.col)
end

function M.goto_next()
  rotate(1)
end

function M.goto_prev()
  rotate(-1)
end

--- Drop the cursor at the primary and take the next occurrence instead.
function M.skip()
  local cur = state.session()
  if not cur or not cur.pattern then
    return
  end
  local pick = free_occurrence(cur, 1)
  if pick then
    state.set_primary(pick.row, pick.col)
  end
end

--- Remove the cursor at the primary; the primary moves to the next cursor.
function M.remove_current()
  local cur = state.session()
  if not cur then
    return
  end
  local target = neighbour(cur, 1)
  if not target then
    require('rosavim.rosa_plugins.rosavisualmulti').stop()
    return
  end
  state.del(cur.buf, target.id)
  state.set_primary(target.row, target.col)
end

--- All cursor positions, the primary included, in buffer order.
function M.positions()
  local cur = state.session()
  if not cur then
    return {}
  end
  local out = state.extras(cur.buf)
  local prow, pcol = state.primary()
  out[#out + 1] = { row = prow, col = pcol, primary = true }
  table.sort(out, function(a, b)
    if a.row ~= b.row then
      return a.row < b.row
    end
    return a.col < b.col
  end)
  return out
end

return M
