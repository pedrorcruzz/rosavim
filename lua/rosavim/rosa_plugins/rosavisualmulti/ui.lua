local M = {}

local api = vim.api
local state = require 'rosavim.rosa_plugins.rosavisualmulti.state'
local cursors = require 'rosavim.rosa_plugins.rosavisualmulti.cursors'
local edit = require 'rosavim.rosa_plugins.rosavisualmulti.edit'

local ns = api.nvim_create_namespace 'rosavm_menu'

local function rvm()
  return require 'rosavim.rosa_plugins.rosavisualmulti'
end

local function notify(msg)
  pcall(function()
    Snacks.notify.warn(msg, { title = 'Rosavisualmulti' })
  end)
end

--- Menu entry that runs keys at every cursor.
local function typed(before)
  return function()
    edit.typed(before)
  end
end

--- Menu entry that only makes sense on occurrences (needs `gn`).
local function on_selection(before)
  return function()
    if not edit.has_pattern() then
      notify 'Needs a word or selection session (<C-n>)'
      return
    end
    edit.typed(before)
  end
end

local function entries_idle()
  return {
    { key = 'w', icon = '󰆿 ', label = 'Select word under cursor', run = rvm().find_under },
    { key = 'a', icon = '󰒅 ', label = 'Select all occurrences', run = rvm().select_all },
    { key = 'j', icon = '󰁅 ', label = 'Add cursor down', run = rvm().add_down },
    { key = 'k', icon = '󰁝 ', label = 'Add cursor up', run = rvm().add_up },
    {
      key = '/',
      icon = '󰍉 ',
      label = 'Cursors from regex',
      run = function()
        M.regex()
      end,
    },
  }
end

local function entries_active()
  return {
    { key = 'n', icon = '󰒭 ', label = 'Next occurrence', run = cursors.next_occurrence },
    { key = 'N', icon = '󰒮 ', label = 'Previous occurrence', run = cursors.prev_occurrence },
    { key = 'a', icon = '󰒅 ', label = 'Select all occurrences', run = cursors.select_all },
    { key = 'j', icon = '󰁅 ', label = 'Add cursor down', run = cursors.add_down },
    { key = 'k', icon = '󰁝 ', label = 'Add cursor up', run = cursors.add_up },
    { key = 'q', icon = '󰩹 ', label = 'Skip and take next', run = cursors.skip },
    { key = 'Q', icon = '󰅗 ', label = 'Remove cursor', run = cursors.remove_current },
    { key = 'i', icon = '󰙊 ', label = 'Insert before', run = typed 'i' },
    { key = 'A', icon = '󰙊 ', label = 'Append at line end', run = typed 'A' },
    { key = 'c', icon = '󰏫 ', label = 'Change selection', run = on_selection 'cgn' },
    { key = 'd', icon = '󰆴 ', label = 'Delete selection', run = on_selection 'dgn' },
    { key = 'D', icon = '󰗨 ', label = 'Delete whole lines', run = typed 'dd' },
    { key = 'y', icon = '󰆏 ', label = 'Yank selection', run = on_selection 'ygn' },
    { key = 'p', icon = '󰆐 ', label = 'Paste over selection', run = on_selection 'gnp' },
    { key = 'u', icon = '󰬴 ', label = 'Lowercase', run = on_selection 'gugn' },
    { key = 'U', icon = '󰬈 ', label = 'Uppercase', run = on_selection 'gUgn' },
    {
      key = 'r',
      icon = '󰳽 ',
      label = 'Rename selection',
      run = function()
        M.rename()
      end,
    },
    {
      key = 's',
      icon = '󰛔 ',
      label = 'Surround selection',
      run = function()
        M.surround()
      end,
    },
    {
      key = '/',
      icon = '󰍉 ',
      label = 'Cursors from regex',
      run = function()
        M.regex()
      end,
    },
    {
      key = '.',
      icon = '󰹠 ',
      label = 'Run normal command',
      run = function()
        M.run_normal()
      end,
    },
    {
      key = '@',
      icon = '󰼍 ',
      label = 'Run macro from register',
      run = function()
        M.run_macro()
      end,
    },
    { key = 'l', icon = '󰉣 ', label = 'Align cursors', run = edit.align },
    {
      key = 'L',
      icon = '󰉣 ',
      label = 'Align on character',
      run = function()
        M.align_char()
      end,
    },
    {
      key = '#',
      icon = '󰎠 ',
      label = 'Number the cursors',
      run = function()
        M.numbers()
      end,
    },
    {
      key = 'f',
      icon = '󰆾 ',
      label = 'Toggle follow (motions move every cursor)',
      run = function()
        vim.bo.follow = not vim.bo.follow
        pcall(function()
          Snacks.notify.info('Follow mode ' .. (vim.bo.follow and 'on' or 'off'), { title = 'Rosavisualmulti' })
        end)
      end,
    },
    { key = 'x', icon = '󰅚 ', label = 'Exit', run = rvm().stop },
  }
end

local function hl_setup()
  local p = require('rosavim.helpers.palette').get()
  api.nvim_set_hl(0, 'RosavmTitle', { fg = p.title, bold = true })
  api.nvim_set_hl(0, 'RosavmBorder', { fg = p.border })
  api.nvim_set_hl(0, 'RosavmKey', { fg = p.key, bold = true })
  api.nvim_set_hl(0, 'RosavmText', { fg = p.text })
  api.nvim_set_hl(0, 'RosavmDim', { fg = p.dim })
end

local function prompt(opts, on_confirm)
  hl_setup()
  local default = opts.default or ''
  local buf = api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].buftype = 'nofile'
  vim.bo[buf].filetype = 'rosavisualmulti'
  api.nvim_buf_set_lines(buf, 0, -1, false, { default })

  local width = math.max(34, math.min(#default + 24, 70))
  local win = api.nvim_open_win(buf, true, {
    relative = 'editor',
    row = math.floor(vim.o.lines * 0.35),
    col = math.floor((vim.o.columns - width) / 2),
    width = width,
    height = 1,
    style = 'minimal',
    border = 'rounded',
    title = opts.title,
    title_pos = 'center',
    footer = ' <CR> confirm  ·  <Esc> cancel ',
    footer_pos = 'center',
    zindex = 70,
  })
  vim.wo[win].winhl = 'Normal:Normal,FloatBorder:RosavmBorder,FloatTitle:RosavmTitle,FloatFooter:RosavmDim'

  local done = false
  local function finish(value)
    if done then
      return
    end
    done = true
    pcall(vim.cmd, 'stopinsert')
    if api.nvim_win_is_valid(win) then
      api.nvim_win_close(win, true)
    end
    vim.schedule(function()
      on_confirm(value)
    end)
  end

  vim.keymap.set({ 'n', 'i' }, '<CR>', function()
    finish(api.nvim_buf_get_lines(buf, 0, 1, false)[1] or '')
  end, { buffer = buf, nowait = true })
  vim.keymap.set({ 'n', 'i' }, '<Esc>', function()
    finish(nil)
  end, { buffer = buf, nowait = true })
  vim.keymap.set('n', 'q', function()
    finish(nil)
  end, { buffer = buf, nowait = true })

  vim.cmd 'startinsert!'
end

local function require_cursors()
  if state.active() then
    return true
  end
  notify 'No cursors selected'
  return false
end

function M.rename()
  if not require_cursors() then
    return
  end
  local selection = edit.has_pattern()
  local title = ('󰳽  Rename %d '):format(state.count())
  prompt({ default = edit.primary_text(), title = title }, function(input)
    if input == nil then
      return
    end
    -- Without an occurrence (column cursors) the text is inserted instead.
    edit.typed(selection and 'cgn' or 'i', input, '<Esc>')
  end)
end

function M.regex()
  prompt({ title = '󰍉  Cursors from regex ' }, function(input)
    if not input or input == '' then
      return
    end
    rvm().from_regex(input)
  end)
end

function M.run_normal()
  if not require_cursors() then
    return
  end
  prompt({ title = '󰹠  Normal command ' }, function(input)
    if not input or input == '' then
      return
    end
    -- Key notation such as <Esc> or <CR> is understood.
    edit.typed(input)
  end)
end

function M.run_macro()
  if not require_cursors() then
    return
  end
  prompt({ title = '󰼍  Macro register ', default = 'q' }, function(input)
    if not input or input == '' then
      return
    end
    edit.typed('@', input:sub(1, 1))
  end)
end

function M.align_char()
  if not require_cursors() then
    return
  end
  prompt({ title = '󰉣  Align on character ' }, function(input)
    if not input or input == '' then
      return
    end
    edit.align_char(input)
  end)
end

function M.surround()
  if not require_cursors() then
    return
  end
  if not edit.has_pattern() then
    notify 'Needs a word or selection session (<C-n>)'
    return
  end
  prompt({ title = '󰛔  Surround with ' }, function(input)
    if not input or input == '' then
      return
    end
    local pairs_map = { ['('] = ')', ['['] = ']', ['{'] = '}', ['<'] = '>' }
    local open = input:sub(1, 1)
    local close = pairs_map[open] or open
    -- `cgn` puts each match in that cursor's own "- register; put it back
    -- between the pair.
    local tc = edit.termcodes
    edit.feed(tc 'cgn' .. open .. tc '<C-r><C-o>-' .. close .. tc '<Esc>')
  end)
end

function M.numbers()
  if not require_cursors() then
    return
  end
  prompt({ title = '󰎠  Number from ', default = '1' }, function(input)
    local n = tonumber(input)
    if not n then
      return
    end
    -- Native `g CTRL-A` writes an ascending counter at each cursor; on an
    -- occurrence session the match is replaced by it.
    edit.typed((edit.has_pattern() and 'dgn' or '') .. math.floor(n) .. 'g<C-a>')
  end)
end

function M.menu()
  hl_setup()

  local live = state.active()
  local entries = live and entries_active() or entries_idle()

  local pad = '  '
  local lines, highlights, map = {}, {}, {}
  table.insert(lines, '')
  for _, e in ipairs(entries) do
    local text = ('%s%s  %s%s'):format(pad, e.key, e.icon, e.label)
    table.insert(lines, text)
    local ln = #lines - 1
    map[ln] = e
    table.insert(highlights, { 'RosavmKey', ln, #pad, #pad + #e.key })
    table.insert(highlights, { 'RosavmText', ln, #pad + #e.key + 2, -1 })
  end
  table.insert(lines, '')

  local width = 44
  for _, l in ipairs(lines) do
    if #l + 6 > width then
      width = math.min(#l + 6, 80)
    end
  end

  local buf = api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].filetype = 'rosavisualmulti'

  local title = live and (' 󰆿 Rosavisualmulti · ' .. state.count() .. ' cursors ') or ' 󰆿 Rosavisualmulti '
  local win = api.nvim_open_win(buf, true, {
    relative = 'editor',
    row = math.floor((vim.o.lines - #lines) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    width = width,
    height = #lines,
    style = 'minimal',
    border = 'rounded',
    title = title,
    title_pos = 'center',
    footer = ' q: close ',
    footer_pos = 'center',
    zindex = 60,
  })
  vim.wo[win].winhl = 'Normal:Normal,FloatBorder:RosavmBorder,FloatTitle:RosavmTitle,FloatFooter:RosavmDim'
  vim.wo[win].cursorline = true

  api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  for _, h in ipairs(highlights) do
    pcall(api.nvim_buf_set_extmark, buf, ns, h[2], h[3], { end_col = h[4] == -1 and #lines[h[2] + 1] or h[4], hl_group = h[1] })
  end
  pcall(api.nvim_win_set_cursor, win, { 2, 0 })

  local function close()
    if api.nvim_win_is_valid(win) then
      api.nvim_win_close(win, true)
    end
  end

  local function run(entry)
    close()
    if entry then
      vim.schedule(function()
        entry.run()
        rvm().refresh()
      end)
    end
  end

  vim.keymap.set('n', 'q', close, { buffer = buf, nowait = true })
  vim.keymap.set('n', '<Esc>', close, { buffer = buf, nowait = true })
  vim.keymap.set('n', '<CR>', function()
    run(map[api.nvim_win_get_cursor(win)[1] - 1])
  end, { buffer = buf, nowait = true })
  for ln, entry in pairs(map) do
    vim.keymap.set('n', entry.key, function()
      run(map[ln])
    end, { buffer = buf, nowait = true })
  end
end

return M
