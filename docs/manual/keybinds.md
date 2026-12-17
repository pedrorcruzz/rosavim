# Keybindings Reference

> Leader key: `<Space>` | Modes: **n** = normal, **i** = insert, **v** = visual, **x** = visual block, **t** = terminal, **o** = operator-pending, **c** = command

## Table of Contents

- [Core](#core)
- [File & Project Navigation](#file--project-navigation)
- [Search & Find](#search--find)
- [LSP](#lsp)
- [Window Management](#window-management)
- [Tabs & Buffers](#tabs--buffers)
- [Git](#git)
- [Testing](#testing)
- [Debugging](#debugging)
- [Formatting & Code Actions](#formatting--code-actions)
- [Terminal](#terminal)
- [AI (Copilot & RosaAI)](#ai-copilot--rosaai)
- [File Operations](#file-operations)
- [Rosadirs (Projects & Obsidian dirs)](#rosadirs-projects--obsidian-dirs)
- [Rosasnippets (Snippet Manager)](#rosasnippets-snippet-manager)
- [Rosapoon (Bookmarks)](#rosapoon-bookmarks)
- [Flash (Motion)](#flash-motion)
- [Yank & Paste (Yanky)](#yank--paste-yanky)
- [UI & Appearance](#ui--appearance)
- [Diagnostics (Trouble)](#diagnostics-trouble)
- [Database (Dadbod)](#database-dadbod)
- [Search & Replace (GrugFar)](#search--replace-grugfar)
- [Obsidian (Notes)](#obsidian-notes)
- [Laravel](#laravel)
- [Spelling](#spelling)
- [Lazy (Plugin Manager)](#lazy-plugin-manager)
- [Miscellaneous](#miscellaneous)

---

## Core

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| i | `kj` | Exit insert mode | Type `kj` quickly instead of reaching for `<Esc>` |
| n | `<BS>` | Switch to last buffer | Press backspace to toggle between your two most recent files |
| x | `<C-j>` | Move selection down | Select lines in visual mode, then `Ctrl+j` to move them down |
| x | `<C-k>` | Move selection up | Select lines in visual mode, then `Ctrl+k` to move them up |
| n | `<A-Down>` | Move current line down | Press `Alt+Down` to swap the current line with the one below |
| n | `<leader>w` | Save file | `Space w` to quick-save |
| n | `<leader>W` | Save without formatting | `Space Shift+w` to save without triggering format-on-save |
| n | `<leader>h` | Clear search highlight | `Space h` after a search to remove all highlights |
| n | `<leader>Q` | Quit | `Space Q` to close with confirmation |

---

## File & Project Navigation

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>e` | File Explorer | `Space e` opens the sidebar file tree — navigate with `j/k`, open with `<CR>` |
| n | `<leader>y` | Yazi file manager | `Space y` opens Yazi in a floating window for full file management |
| n | `<leader><space>` | Find files | `Space Space` then type part of a filename to fuzzy-find it |
| n | `<leader>fs` | Smart find | `Space f s` uses smart context to find the most relevant files |
| n | `<leader>ff` | Find files | `Space f f` opens the file picker |
| n | `<leader>fb` | Find buffers | `Space f b` to switch between open buffers |
| n | `<leader>fg` | Find git files | `Space f g` to search only git-tracked files |
| n | `<leader>fr` | Recent files | `Space f r` to open recently edited files |
| n | `<leader>fc` | Find config file | `Space f c` to quickly jump to a Rosavim config file |
| n | `<leader>fp` | Discover projects | `Space f p` to browse and switch between projects |
| n | `<leader>;` | Dashboard | `Space ;` returns to the Rosavim dashboard |

---

## Search & Find

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>sg` | Grep | `Space s g` then type a pattern — searches across all project files |
| n | `<leader>sb` | Grep buffers | `Space s b` to search only within open buffers |
| n,x | `<leader>sw` | Grep word | `Space s w` greps the word under cursor or visual selection |
| n | `<leader>/` | Buffer lines | `Space /` to fuzzy-search within the current buffer |
| n | `<leader>:` | Command history | `Space :` to browse and re-run previous commands |
| n | `<leader>s/` | Search history | `Space s /` to browse previous search patterns |
| n | `<leader>sc` | Command history | `Space s c` as an alternative to access command history |
| n | `<leader>sC` | Commands | `Space s Shift+c` to browse all available commands |
| n | `<leader>sd` | Diagnostics | `Space s d` to search all project diagnostics |
| n | `<leader>sD` | Buffer diagnostics | `Space s Shift+d` for current buffer diagnostics only |
| n | `<leader>sH` | Help pages | `Space s Shift+h` to search Neovim help documentation |
| n | `<leader>sh` | Highlights | `Space s h` to browse highlight groups |
| n | `<leader>si` | Icons | `Space s i` to search and insert icons |
| n | `<leader>sj` | Jumps | `Space s j` to browse the jump list |
| n | `<leader>sk` | Keymaps | `Space s k` to search all keybindings |
| n | `<leader>sl` | Location list | `Space s l` to browse the location list |
| n | `<leader>sm` | Marks | `Space s m` to browse marks |
| n | `<leader>sM` | Man pages | `Space s Shift+m` to search man pages |
| n | `<leader>sp` | Plugin spec | `Space s p` to search lazy.nvim plugin specs |
| n | `<leader>sq` | Registers | `Space s q` to browse register contents |
| n | `<leader>sR` | Quickfix list | `Space s Shift+r` to browse the quickfix list |
| n | `<leader>su` | Undo history | `Space s u` to browse and restore from undo tree |
| n | `<leader>sr` | LSP references | `Space s r` to list all usages of the symbol under the cursor (same as `gr`) |
| n | `<leader>ss` | LSP symbols | `Space s s` to search symbols in the current buffer |
| n | `<leader>sS` | Workspace symbols | `Space s Shift+s` to search symbols across the workspace |

---

## LSP

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `gd` | Go to definition | On a function call, press `gd` to jump to where it's defined |
| n | `gD` | Go to declaration | Press `gD` to jump to the symbol's declaration |
| n | `gr` | References | On a function name, press `gr` to see all usages across the project (also `<leader>sr`) |
| n | `gI` | Go to implementation | On an interface method, press `gI` to find its implementations |
| n | `gy` | Go to type definition | Press `gy` to jump to the type definition of the symbol |
| n | `gp` | Rosapreview: Definition | Press `gp` to see the definition in a floating preview window |
| n | `gP` | Rosapreview: Close All | Press `gP` to close all preview windows |
| n | `<leader>r` | Rename symbol | `Space r` on a variable, type the new name - renames across the project |
| n | `<leader>la` | Code action | `Space l a` to see available code actions (imports, fixes, refactors) |
| n | `<leader>R` | Rename file | `Space Shift+r` to rename the current file and update all imports |
| n | `<leader>Q` | Rosapreview: Expand Vsplit | Open the preview definition in a vertical split |
| n | `<leader>M` | Rosapreview: Replace Window | Open the preview definition replacing the current window |

---

## Window Management

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<C-h>` | Move to left split | `Ctrl+h` to move focus to the window on the left |
| n | `<C-j>` | Move to below split | `Ctrl+j` to move focus to the window below |
| n | `<C-k>` | Move to above split | `Ctrl+k` to move focus to the window above |
| n | `<C-l>` | Move to right split | `Ctrl+l` to move focus to the window on the right |
| n | `<left>` | Resize left | Arrow left to shrink/grow the split horizontally |
| n | `<down>` | Resize down | Arrow down to adjust split height |
| n | `<up>` | Resize up | Arrow up to adjust split height |
| n | `<right>` | Resize right | Arrow right to shrink/grow the split horizontally |
| n | `<leader>cq` | Split vertical | `Space c q` to create a vertical split |
| n | `<leader>ce` | Split horizontal | `Space c e` to create a horizontal split |
| n | `<leader>ca` | Toggle split orientation | `Space c a` flips the current split between vertical (side-by-side) and horizontal (stacked) |
| n | `<leader>cc` | Close window | `Space c c` to close the current window |
| n | `<leader>cC` | Close other editor windows | `Space c Shift+c` to close the other editor windows, leaving the sidebars and the panels alone |
| n | `<leader>cX` | Close everything else | `Space c Shift+x` to leave only the focused window - it also takes the Rosaterm and RosaAI panels, the other sidebars and any stray float. The Snacks explorer is the one exception and stays open. Focused on a panel, one editor pane stays behind (Neovim always keeps a native window) |
| n | `<leader>ch` | Swap left | `Space c h` to swap the current window to the left. Focused on a Rosaterm panel, it trades places with the Rosaterm on its left and never touches the editor layout |
| n | `<leader>cl` | Swap right | `Space c l` to swap the current window to the right. Focused on a Rosaterm panel, it trades places with the Rosaterm on its right |
| n | `<leader>ck` | Swap up | `Space c k` to swap the current window up. Focused on a Rosaterm panel, it trades places with the Rosaterm above it |
| n | `<leader>cj` | Swap down | `Space c j` to swap the current window down. Focused on a Rosaterm panel, it trades places with the Rosaterm below it |
| n | `<leader>cs` | Pick & swap | `Space c s` picks another file window and swaps buffers with it. Focused on a Rosaterm/RosaAI panel instead, it trades sessions with another open panel of the same kind - straight away when there are 2, Rosapicker to choose among 3+ |
| n | `<leader>c1` | Resize left 1/3 | Resize the current window to occupy 1/3 from the left |
| n | `<leader>c2` | Resize right 2/3 | Resize the current window to occupy 2/3 from the right |
| n | `<leader>c3` | Resize up 1/3 | Resize the current window to occupy 1/3 from the top |
| n | `<leader>c4` | Resize down 2/3 | Resize the current window to occupy 2/3 from the bottom |
| n | `<leader>cr` | Reset window sizes | Reset all windows to equal sizes |
| n | `<leader>1` | Focus left window | `Space 1` to jump to the left window, including a Rosaterm/RosaAI panel docked there |
| n | `<leader>2` | Focus right window | `Space 2` to jump to the right window, including a Rosaterm/RosaAI panel docked there |
| n | `<leader>3` | Focus bottom window | `Space 3` to jump to the bottom window, including a Rosaterm/RosaAI panel docked there |
| n | `<leader>4` | Focus top window | `Space 4` to jump to the top window, including a Rosaterm/RosaAI panel docked there |
| n | `<leader>cm` | Rosamaximize (files) | `Space c m` to maximize the current window among the file/editor windows only, or restore the layout - any open Rosaterm/RosaAI panel stays exactly as it was (shows a `max` badge + lualine indicator) |
| n | `<leader>cM` | Rosamaximize (all) | `Space c Shift+m` to maximize the current window and hide everything else too, including any open Rosaterm/RosaAI panel, or restore the layout (shows a `max` badge + lualine indicator) |
| n | `<leader>m` | Pick a window | `Space m` to visually pick which window to focus |
| n | `<leader>S` | Pick a window | `Space S` does the same as `Space m`, reachable with the left hand alone |

---

## Tabs & Buffers

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>J` | Previous buffer | `Space Shift+j` to go to the previous buffer |
| n | `<leader>K` | Next buffer | `Space Shift+k` to go to the next buffer |
| n | `<leader>tt` | New tab | `Space t t` to create a new tab |
| n | `<leader>tj` | Previous tab | `Space t j` to go to the previous tab |
| n | `<leader>tk` | Next tab | `Space t k` to go to the next tab |
| n | `<leader>tc` | Close tab | `Space t c` to close the current tab |
| n | `<leader>tC` | Close other tabs | `Space t Shift+c` to close all tabs except the current one |
| n | `<leader>t1`-`t0` | Go to tab N | `Space t 1` through `t 0` to jump to tab 1-10 |
| n | `<leader>tf` | Pick tab (Snacks) | `Space t f` to open a tab picker and switch tabs |
| n | `<leader>st` | Pick tab (Snacks) | `Space s t` to open a tab picker and switch tabs |
| n | `<leader>fw` | Pick tab (Snacks) | `Space f w` to open a tab picker and switch tabs |

### Bufferline

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>bb` | Pick buffer | `Space b b` to pick a buffer by letter |
| n | `<leader>bf` | Find buffers | `Space b f` to search open buffers |
| n | `<leader>bp` | Pick close buffer | `Space b p` to pick a buffer to close |
| n | `<leader>bh` | Close left | `Space b h` to close all buffers to the left |
| n | `<leader>bl` | Close right | `Space b l` to close all buffers to the right |
| n | `<leader>bC` | Close others | `Space b Shift+c` to close all buffers except the current one |
| n | `<leader>bj` | Previous buffer | `Space b j` to cycle to the previous buffer |
| n | `<leader>bk` | Next buffer | `Space b k` to cycle to the next buffer |
| n | `<leader>bq` | Sort by directory | `Space b q` to sort buffers by directory |
| n | `<leader>be` | Sort by extension | `Space b e` to sort buffers by file extension |
| n | `<leader>br` | Sort by relative dir | `Space b r` to sort buffers by relative directory |
| n | `<leader>q` | Close window | `Space q` closes the current window (same as `Space c c`) |
| n | `<leader>lb` | Toggle bufferline | `Space l b` to show/hide the buffer tab bar |

---

## Git

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>gt` | Toggle line blame | `Space g t` to show/hide inline blame on the current line |
| n | `<leader>gl` | Blame line (float) | `Space g l` to see blame info in a floating window |
| n | `<leader>gg` | Lazygit | `Space g g` to open lazygit in a floating terminal |
| n | `<leader>gc` | Git log | `Space g c` to browse the commit log |
| n | `<leader>gb` | Git branches | `Space g b` to browse and switch branches |
| n | `<leader>gs` | Git status | `Space g s` to see the current git status |
| n | `<leader>gS` | Git stash | `Space g Shift+s` to browse stashed changes |
| n | `<leader>gd` | Git diff (hunks) | `Space g d` to browse diff hunks |
| n | `<leader>gf` | Git log (file) | `Space g f` to see the git log for the current file |
| n | `<leader>gL` | Git log (line) | `Space g Shift+l` to see the git log for the current line |
| n | `<leader>gr` | Git Review | `Space g r` to open/toggle a keep/reject review of **all** changes vs `HEAD` (same panel as the AI review) |

---

## Testing

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>nn` | Rosatest menu | `Space n n` with cursor inside a test function to run just that test |
| n | `<leader>nf` | Run file tests | `Space n f` to run all tests in the current file |
| n | `<leader>nl` | Run last test | `Space n l` to re-run the last executed test |
| n | `<leader>ns` | Stop tests | `Space n s` to stop currently running tests |
| n | `<leader>no` | Test output | `Space n o` to see the output of the last test run |
| n | `<leader>np` | Output panel | `Space n p` to open the test output panel |
| n | `<leader>nt` | Test summary | `Space n t` to toggle the test summary sidebar |
| n | `<leader>nw` | Watch file | `Space n w` to watch the file and re-run tests on save |
| n | `<leader>nga` | Go: Add test | `Space n g a` to generate a test for the current Go function |
| n | `<leader>ngA` | Go: Add all tests | `Space n g Shift+a` to generate tests for all Go functions in the file |

---

## Debugging

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>ds` | Start / Continue | `Space d s` to start the debugger or continue execution |
| n | `<leader>dq` | Terminate | `Space d q` to stop the debug session |
| n | `<leader>db` | Toggle breakpoint | `Space d b` on any line to set/remove a breakpoint |
| n | `<leader>dc` | Clear breakpoints | `Space d c` to remove all breakpoints |
| n | `<leader>dt` | Toggle DAP UI | `Space d t` to open/close the debug UI panels |
| n | `<leader>df` | DAP UI float | `Space d f` to open the debug UI in a floating window |
| n | `<leader>dd` | Step over | `Space d d` to execute the current line and move to the next |
| n | `<leader>di` | Step into | `Space d i` to step into a function call |
| n | `<leader>do` | Step out | `Space d o` to step out of the current function |
| n | `<leader>dp` | Pause | `Space d p` to pause a running debug session |
| n | `<leader>dr` | Rerun | `Space d r` to restart the debug session |
| n | `<leader>dR` | Restart frame | `Space d Shift+r` to restart the current stack frame |
| n | `<leader>dn` | New session | `Space d n` to start a new debug configuration |
| n | `<leader>de` | Eval expression | `Space d e` to evaluate an expression in the debug context |
| n | `<leader>dD` | Disconnect | `Space d Shift+d` to disconnect from the debug adapter |

---

## Formatting & Code Actions

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n,v | `<leader>lf` | Format file/selection | `Space l f` to format the current file — or select lines first to format only those |

---

## Terminal

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n,t | `<C-\>` | Toggle terminal | `Ctrl+\` to open/close a floating terminal |
| n,t | `<S-x>` | Horizontal terminal | `Shift+x` to toggle a horizontal split terminal |
| n,t | `<S-z>` | Float terminal | `Shift+z` to toggle a floating terminal |
| n | `<leader>cii` | Horizontal split | `Space c i i` to open a horizontal terminal split |
| n | `<leader>cie` | Vertical split | `Space c i e` to open a vertical terminal split |

With a Rosaterm panel focused, the arrow keys resize it in **normal mode** only (vertical panel changes width, horizontal changes height, docked pairs answer all four arrows). In terminal/insert mode the arrows stay free for the shell itself, so `<up>` still walks the command history. Press `<Esc>` to drop to normal mode first when you want to resize.

---

## AI (Copilot & RosaAI)

### Copilot

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| i | `<Tab>` | Accept suggestion | While typing, press `Tab` to accept the Copilot suggestion |
| i | `<C-l>` | Next suggestion | `Ctrl+l` to cycle to the next Copilot suggestion |
| i | `<C-h>` | Previous suggestion | `Ctrl+h` to cycle to the previous Copilot suggestion |
| i | `<C-d>` | Dismiss suggestion | `Ctrl+d` to dismiss the current Copilot suggestion |
| n | `<leader>aia` | Auth | `Space a i a` to authenticate with GitHub Copilot |
| n | `<leader>aii` | Toggle | `Space a i i` to toggle Copilot on/off (persisted) |
| n | `<leader>ail` | Lualine icon | `Space a i l` to show/hide the Copilot icon on the statusline (persisted) |
| n | `<leader>aip` | Panel | `Space a i p` to open the Copilot suggestions panel |

### RosaAI

Native AI CLI integration for Claude, Cursor, OpenClaude, OpenCode, Gemini and friends. Each tool gets its own persistent terminal session — switching tools or layouts preserves history. The picker on `<leader>aa` only appears the very first time; after that it just toggles the last open layout.

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n,t,i,x | `<C-.>` | Focus RosaAI | `Ctrl+.` to focus the RosaAI window |
| n | `<leader>aa` | Toggle CLI (smart) | First time prompts layout `v/h/f`; afterwards toggles last layout |
| x | `<leader>aa` | Ask AI (preview + prompt) | Select code, `Space a a` to open a preview window + prompt below |
| n | `<leader>av` | Open Vertical | Opens (or hides if already vertical) on the edge opposite the Snacks Explorer, dynamically |
| n | `<leader>ah` | Open Horizontal | Opens (or hides if already horizontal) at the bottom |
| n | `<leader>af` | Open Float | Opens (or hides if already float) as a centered floating window |
| n | `<leader>as` | Select CLI | Pick from the list of CLIs whose binary is installed |
| n,x | `<leader>at` | Send `{this}` | Send the current cursor reference (`@file:line`) |
| n | `<leader>al` | Send `{file}` | Send the whole file reference (`@file`) |
| x | `<leader>av` | Send selection | Send the visual selection range (`@file:start-end`) |
| n,x | `<leader>ap` | Select prompt | Pick from built-in prompt templates (explain / review / refactor / ...) |
| n | `<leader>ac` | Toggle Claude | Open/hide Claude (`claude`) |
| n | `<leader>aC` | Toggle Claude YOLO | Open/hide Claude with `--dangerously-skip-permissions` |
| n | `<leader>au` | Toggle Cursor | Open/hide `cursor-agent` |
| n | `<leader>aU` | Toggle Cursor YOLO | Open/hide `cursor-agent --yolo` |
| n | `<leader>ao` | Toggle OpenClaude | Open/hide `openclaude` |
| n | `<leader>ae` | Toggle OpenCode | Open/hide `opencode` |
| n | `<leader>ag` | Toggle Gemini | Open/hide `gemini` |
| n | `<leader>ar` | Review AI Changes | `Space a r` to open/toggle the review of **AI-only** edits (green/red inline diffs + overview panel) |
| n | `<leader>ab` | Mark Review Baseline | `Space a b` to manually set the "before" point the review compares against |
| n | `<leader>aR` | Review (master switch) | `Space a R` to enable/disable the whole Review feature - when off, `<leader>ar` / `<leader>ab` are removed and no baseline is captured (persisted) |
| n | `<leader>aA` | Auto Review | `Space a A` to auto-open the review panel after the AI finishes editing files (persisted, off by default) |

Inside the CLI terminal: single `<Esc>` exits to nvim normal mode; double `<Esc>` within 300ms sends a literal `ESC` to the CLI (cancel current operation). In **normal mode** the arrow keys resize the window (vertical → width, horizontal → height, float → both axes, kept centered); the size persists per position until you pick a named size preset. The arrows stay free for the CLI itself while in terminal/insert mode. While RosaAI is focused, the lualine mode block shows `ROSAAI`.

#### Review AI Changes

`<leader>ar` opens a Cursor/VSCode-style review of the file edits RosaAI made on disk, comparing against a snapshot baseline taken automatically when you opened the CLI. It shows **only the AI's own changes**: the AI's result is frozen at the end of each turn, so edits you make yourself afterwards are filtered out of the panel (a manual edit landing exactly on top of an AI hunk is the one ambiguous case). Changes show as green/red inline diffs, and a floating overview panel lists every touched file so you can keep or reject each hunk. The panel has a built-in search box to fuzzy-filter the list, an `f` filter to narrow by git status, and a `p` preview that shows a file's diff in a rosapreview float beside the panel.

Want to review **everything** in the repo (your edits included), not just the AI's? Use `<leader>gr` (**Git Review**) — the exact same panel and keys, but diffed against `HEAD`.

**In the overview panel (normal mode):**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `j` / `k` (or `↓`/`↑`) | Move down / up | Move between the listed files |
| n | `a` / `i` / `/` | Search files | Enter the search box and fuzzy-filter the list as you type |
| n | `<CR>` | Jump to hunk | Open the file and jump to the change under the cursor |
| n | `e` | Keep file | Accept all changes in the selected file |
| n | `r` | Reject file | Discard all changes in the selected file |
| n | `p` | Preview | Open the selected file's diff in a rosapreview float beside the panel |
| n | `f` | Filter by status | Cycle the list: all → added → modified (shown in the title) |
| n | `A` | Keep all | Accept every pending change across all files |
| n | `R` | Reject all | Discard every pending change across all files |
| n | `q` / `<Esc>` | Close panel | Close the overview panel |

**In the search box (insert mode):**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| i | *(type)* | Filter | Fuzzy-filter the file list live as you type |
| i | `↓`/`↑`, `<C-j>`/`<C-k>`, `<C-n>`/`<C-p>` | Move selection | Move the highlighted file without leaving the box |
| i | `<CR>` | Jump | Jump to the selected file |
| i | `<C-f>` | Filter by status | Cycle the status filter without leaving the box |
| i | `<Esc>` | Back to list | Return to the list in normal mode (keeps the filter) |
| i | `<C-c>` | Close panel | Close the whole panel |

**In a reviewed buffer:**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `]h` | Next hunk | Jump to the next AI change in the file |
| n | `[h` | Previous hunk | Jump to the previous AI change in the file |
| n | `<leader>ak` | Keep hunk | Accept the change under the cursor |
| n | `<leader>ax` | Reject hunk | Discard the change under the cursor |
| n | `<leader>aK` | Keep all | Accept every change in the file |
| n | `<leader>aX` | Reject all | Discard every change in the file |
| n | `<leader>ar` | Reopen panel | Reopen the floating overview panel |

---

## File Operations

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>xx` | Rosafile menu | `Space x x` to open the file operations popup |
| n | `<leader>xa` | Create file here | `Space x a` to create a file in the current directory |
| n | `<leader>xd` | Delete file | `Space x d` to delete the current file |
| n | `<leader>xn` | Rename file | `Space x n` to rename the current file |
| n | `<leader>xc` | Duplicate file | `Space x c` to duplicate the current file |
| n | `<leader>xi` | File info | `Space x i` to show current file information |
| n | `<leader>xr` | Create from root | `Space x r` to create a file from project root |

---

## Rosadirs (Projects & Obsidian dirs)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>lp` | Rosadirs menu | `Space l p` to open the directory manager popup |
| n (in menu) | `a` | Add project | Type a path (use `/*` to treat subfolders as projects) |
| n (in menu) | `d` | Remove project | Picker opens with all project entries |
| n (in menu) | `c` | Clear projects | Confirms then removes every project directory |
| n (in menu) | `A` | Add Obsidian vault | Type the vault path |
| n (in menu) | `D` | Remove Obsidian vault | Picker opens with all vault entries |
| n (in menu) | `C` | Clear Obsidian vaults | Confirms then removes every vault |
| n (in menu) | `X` | Clear EVERYTHING | Wipes both lists after confirm |
| n (in menu) | `q` / `<Esc>` | Close | Closes the menu |

> Changes apply live: project updates take effect immediately, and Obsidian re-runs `Workspace.setup` if already loaded. Only the **first** Obsidian vault added in a session needs a restart (the plugin was skipped at startup).

---

## Rosasnippets (Snippet Manager)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>lo` | Rosasnippets panel | `Space l o` opens the snippet manager (grouped list + live-filter search bar) |
| n (panel) | `↵` | Edit body | Body editor with syntax highlight and autosave — changes hot-reload into completion |
| n (panel) | `a` | Add snippet | 4-step wizard: filetype → trigger → description → starter preset, ending in the body editor |
| n (panel) | `e` | Edit trigger/desc | Two prefilled prompts (`Edit 1/2 · Trigger`, `Edit 2/2 · Description`), saved as confirmed |
| n (panel) | `d` | Delete snippet | Asks for confirmation |
| n (panel) | `o` | Open JSON file | Jumps straight to the snippet inside `snippets/<filetype>.json` |
| n (panel) | `p` | Preview file | Rosapreview docks beside the panel (slides back on close) |
| n (panel) | `f` | Filter by language | Mini popup (same style as the theme selector); `none` clears — active filter shows in the title |
| n (panel) | `t` | Presets | Save the selected snippet as a personal preset, or browse all presets |
| n (panel) | `/` or `i` | Search | Fuzzy live filter; `<C-j>`/`<C-k>` move the selection while typing, `<Esc>` keeps the filter |
| n (panel) | `q` / `<Esc>` | Close | Closes the panel |
| i (body editor) | `<C-t>` | Next tabstop | Inserts the next numbered `${N:}` at the cursor |
| n (preset browser) | `j`/`k` | Navigate | The read-only preview pane follows the selection live |
| n (preset browser) | `e` / `r` / `d` | Edit body / rename / delete | Personal presets (★) only — built-ins are view-only |

> Snippets are VSCode-format JSON in `snippets/<filetype>.json`, expanded by native `vim.snippet` (`<Tab>`/`<S-Tab>` jump between placeholders while a snippet is active). Personal presets live in `~/.config/rosasnippets/templates.json` — outside the Rosavim config, so they never ship with the distro. Every change hot-reloads into blink.cmp instantly, no restart.

---

## Rosapoon (Bookmarks)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>oo` | Pin | `Space o o` to pin/unpin the current file |
| n | `<leader>oe` | Menu | `Space o e` to manage pinned files (jump, delete, reorder) |
| n | `dd` (in menu) | Remove pin | In the Rosapoon menu, `dd` on a tag to remove it |
| v | `d` (in menu) | Remove selected | In the Rosapoon menu, select tags in visual mode and `d` to remove them |
| n | `DD` (in menu) | Remove all | In the Rosapoon menu, `DD` to remove all tags at once |
| n | `<leader>o1`-`o0` | Jump 1-10 | `Space o 1` to instantly jump to your first pinned file |
| n | `<leader>of` | Search | `Space o f` to fuzzy-search pinned files |
| n | `<leader>oj` | Prev | `Space o j` to cycle to the previous pin |
| n | `<leader>ok` | Next | `Space o k` to cycle to the next pin |

---

## Flash (Motion)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n,x,o | `s` | Flash jump | Press `s` then type characters — labels appear for instant jumping |
| n,x,o | `S` | Flash treesitter | Press `Shift+s` to select treesitter nodes with labels |
| o | `r` | Remote flash | In operator-pending mode, `r` to flash-jump to a remote location |
| o,x | `R` | Treesitter search | `Shift+r` to search and select treesitter nodes |
| c | `<C-s>` | Toggle flash search | `Ctrl+s` in command mode to toggle flash for `/` searches |

---

## Yank & Paste (Rosayank)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n,x | `<leader>p` | Yank history | `Space p` to browse and paste from yank history (persisted across sessions) |
| n | `<leader>P` | Yank menu | `Space P` to open yank menu with numbered entries, `dd` remove, `DD` clear all |

---

## UI & Appearance

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>lqt` | Toggle dark/light | `Space l q t` to switch between dark and light mode |
| n | `<leader>lqij` | Invert BG: rosajet | `Space l q i j` swaps rosajet's editor background with its explorer/tab chrome background |
| n | `<leader>lqim` | Invert BG: rosamin | `Space l q i m` same swap for rosamin |
| n | `<leader>lqiv` | Invert BG: rosavintage | `Space l q i v` same swap for rosavintage |
| n | `<leader>lqs` | Select theme | `Space l q s` to pick one of the bundled themes (rosamin / rosavintage / rosanight / rosajet) |
| n | `<leader>lqm` | Select Render Markdown theme | `Space l q m` to pick the render-markdown preset (none / lazy / obsidian) |
| n | `<leader>lqg` | Select lualine separator | `Space l q g` to pick a statusline separator preset (rounded / bar / arrow / slant) |
| n | `<leader>lqe` | Toggle transparent | `Space l q e` to toggle background transparency |
| n | `<leader>lqna` | Borderless: All | `Space l q n a` to blend every tool's borders into their own bg at once (persists) |
| n | `<leader>lqnw` | Borderless: Which-Key | `Space l q n w` to blend only the which-key border |
| n | `<leader>lqns` | Borderless: Snacks Picker | `Space l q n s` to blend the snacks picker input, list, preview and outer box borders |
| n | `<leader>lqnp` | Borderless: Rosapick | `Space l q n p` to blend only the rosapick label border |
| n | `<leader>lqnb` | Borderless: Blink.cmp | `Space l q n b` to blend the completion menu, docs and signature borders |
| n | `<leader>lqnr` | Borderless: Rosaterm | `Space l q n r` to blend the rosaterm float, split and title chip borders |
| n | `<leader>lqni` | Borderless: RosaAI | `Space l q n i` to blend the RosaAI panel, chip and ask/preview borders |
| n | `<leader>lqnn` | Borderless: Notify | `Space l q n n` to blend the notification borders on every level |
| n | `<leader>lqfa` / `<leader>lqfA` | Force dark bg: All | `Space l q f a` (light mode) / `Space l q f A` (dark mode) to flip the #000 background on rosaterm, rosaai, yazi and lazygit at once; reads as on only while all four are on (persists) |
| n | `<leader>lqfr` / `<leader>lqfR` | Rosaterm force dark bg | `Space l q f r` (light mode) / `Space l q f R` (dark mode) to force a #000 background on Rosaterm instead of the theme bg (persists) |
| n | `<leader>lqfi` / `<leader>lqfI` | RosaAI force dark bg | `Space l q f i` (light mode) / `Space l q f I` (dark mode) to force a #000 background on the RosaAI panel instead of the theme bg (persists) |
| n | `<leader>lqfy` / `<leader>lqfY` | Yazi force dark bg | `Space l q f y` (light mode) / `Space l q f Y` (dark mode) to force a #000 background on the yazi float instead of the theme bg (persists) |
| n | `<leader>lqfg` / `<leader>lqfG` | Lazygit force dark bg | `Space l q f g` (light mode) / `Space l q f G` (dark mode) to force a #000 background on the lazygit float instead of the theme bg (persists) |
| n | `<leader>lqy` | Toggle lualine bar-y transparency | `Space l q y` — on (default) blends the lualine centre/y bar with the theme bg; off shows the original solid `#1a1a1a` bar (works in both auto and custom lualine themes) |
| n | `<leader>lqh` | Toggle Min Icons: Files | `Space l q h` — off (default) keeps mini.icons' per-category colours; on flattens every MiniIcons* glyph to a single neutral grey, in every theme |
| n | `<leader>lqj` | Toggle Min Icons: Folders | `Space l q j` — off (default) keeps the current nerd-font folder glyphs; on swaps the explorer's closed/open folder glyphs for a minimalist pair (independent of the Files toggle above); takes effect immediately on an already-open explorer, no restart needed |
| n | `<leader>lqdt` | Toggle dashboard gif | `Space l q d t` to enable/disable the chafa gif (persisted, hot-reload) |
| n | `<leader>lqds` | Search dashboard gif | `Space l q d s` to pick a new image from `dashboard_img/` (persisted, hot-reload) |
| n | `<leader>lqdc` | Configure dashboard gif | `Space l q d c` opens a popup — press `h`, `w`, or `i` to edit just height/width/indent (persisted, hot-reload) |
| n | `<leader>lw` | Toggle wrap | `Space l w` to toggle line wrapping |
| n | `<leader>lg` | Toggle relative numbers | `Space l g` to toggle relative line numbers |
| n | `<leader>ln` | Toggle line numbers | `Space l n` to toggle line numbers on/off |
| n | `<leader>lz` | Toggle Rosazen | `Space l z` to toggle Rosazen — distraction-free mode (maximizes + centers the window, hides UI chrome; persists across sessions) |
| n | `<leader>li` | Toggle indent guides | `Space l i` to toggle indent guide lines |
| n | `<leader>lk` | Toggle dim | `Space l k` to dim inactive code |
| n | `<leader>ly` | Toggle cursor shape | `Space l y` — on by default (block cursor in normal mode); turn off for a thin vertical bar (`ver25`) in every mode |
| n | `<leader>lY` | Toggle cursor line | `Space l Y` to show/hide the current-line highlight (on by default) |
| n | `<leader>ll` | Toggle lualine | `Space l l` to show/hide the statusline |
| n | `<leader>lu` | Toggle dropbar | `Space l u` to show/hide the breadcrumb bar |
| v | `an` | Select parent node | In visual mode, expand selection to the parent treesitter node |
| v | `in` | Select child node | In visual mode, shrink selection to a child treesitter node |
| v | `]n` | Next sibling node | In visual mode, move selection to the next sibling node |
| v | `[n` | Previous sibling node | In visual mode, move selection to the previous sibling node |
| n | `<leader>lc` | Toggle Incline | `Space l c` to show/hide the floating filename indicator |
| n | `<leader>ls` | Toggle auto-save | `Space l s` to enable/disable auto-save |
| n | `<leader>lm` | Toggle Image Preview | `Space l m` to toggle persistent image preview on/off (default: off) |
| n | `<leader>laml` | Rosamaximize lualine indicator | `Space l a m l` to show/hide the `max` indicator on the lualine |
| n | `<leader>lamb` | Rosamaximize buffer badge | `Space l a m b` to show/hide the floating `max` badge on the buffer |
| n | `<leader>lamn` | Rosamaximize name/icon | `Space l a m n` to switch between the `max` text and icon-only |
| n | `<leader>lqx` | Rosamaximize border | `Space l q x` to open a popup to select the badge border (none / rounded / straight) |
| n | `<leader>lv` | Toggle Rosatag | `Space l v` to enable/disable the whole Rosatag plugin (auto close + live rename, default: on) |
| n | `<leader>latc` | Rosatag auto close tag | `Space l a t c` to enable/disable auto closing tags (default: on) |
| n | `<leader>latr` | Rosatag auto live rename tag | `Space l a t r` to enable/disable live renaming of the paired tag (default: on) |
| n | `<leader>lqp` | Picker Layout | `Space l q p` to open a popup to select picker layout preset |
| n | `<leader>lasp` | Picker Preview | `Space l a s p` to toggle picker preview on/off |
| n | `<leader>lass` | Smooth Scrolling | `Space l a s s` to toggle the scroll animation on/off (default: on) |
| n | `<leader>lqo` | Picker Border | `Space l q o` to open a popup to select picker border style |
| n | `<leader>lqw` | Which-Key Preset | `Space l q w` to open a popup to select which-key preset |
| n | `<leader>lqb` | Which-Key Border | `Space l q b` to open a popup to select which-key border style |
| n | `<leader>uu` | Toggle Render Markdown | `Space u t` to toggle enhanced markdown rendering |
| n | `<leader>ua` | Markdown preview | `Space u a` to open markdown preview in the browser |
| n | `<leader>zz` | Pick winbar symbol | `Space z z` to pick a symbol from the breadcrumb bar |
| n | `<leader>zs` | Go to context start | `Space z s` to jump to the start of the current symbol/context |
| n | `<leader>zn` | Select next context | `Space z n` to open a menu and pick a sibling context at the same level |

---

## Diagnostics (Trouble)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>,,` | Diagnostics | `Space , ,` to open the diagnostics panel for the whole project |
| n | `<leader>,x` | Buffer diagnostics | `Space , x` to see diagnostics for the current buffer only |
| n | `<leader>,s` | Symbols | `Space , s` to browse document symbols in Trouble |
| n | `<leader>,l` | LSP references | `Space , l` to see LSP definitions and references |
| n | `<leader>,g` | Location list | `Space , g` to browse the location list |
| n | `<leader>,q` | Quickfix list | `Space , q` to browse the quickfix list |

---

## Database (Dadbod)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>vb` | Toggle DBUI | `Space v b` to open the database UI |
| n | `<leader>va` | Add connection | `Space v a` to add a new database connection string |
| n | `<leader>vf` | Find buffer | `Space v f` to find a specific query buffer |

---

## Search & Replace (GrugFar)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>lee` | GrugFar | `Space l e e` to open the search & replace panel |
| n | `<leader>lei` | GrugFar (current file) | `Space l e i` to search & replace in the current file only |
| v | `<leader>lev` | GrugFar (selection) | Select text, `Space l e v` to search & replace the selection |
| n | `<leader>lew` | GrugFar (word) | `Space l e w` to search & replace the word under cursor |

---

## Todo Comments

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `]t` | Next todo | `]t` to jump to the next TODO/FIXME/HACK comment |
| n | `[t` | Previous todo | `[t` to jump to the previous TODO comment |
| n | `<leader>ftt` | Find all todos | `Space f t t` to search all TODO comments in the project |
| n | `<leader>ftf` | Find FIX | `Space f t f` to find all FIX/FIXME comments |
| n | `<leader>fte` | Find TODO | `Space f t e` to find all TODO comments |
| n | `<leader>ftn` | Find NOTE | `Space f t n` to find all NOTE comments |
| n | `<leader>fti` | Find INFO | `Space f t i` to find all INFO comments |
| n | `<leader>fth` | Find HACK | `Space f t h` to find all HACK comments |
| n | `<leader>ftw` | Find WARN | `Space f t w` to find all WARN comments |
| n | `<leader>lh` | Toggle plugin | `Space l h` to enable/disable todo-comments entirely (persists) |
| n | `<leader>lqcb` | Toggle background | `Space l q c b` to toggle the colored background chip (persists) |
| n | `<leader>lqcf` | Toggle foreground | `Space l q c f` to color the text instead of the background (persists) |

---

## CodeSnap (Screenshots)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| x | `<leader>lP` | Snap to clipboard | Select code, `Space l Shift+p` to copy a screenshot to clipboard |
| x | `<leader>lp` | Snap to file | Select code, `Space l p` to save a screenshot |
| x | `<leader>lH` | Highlight to clipboard | Select code, `Space l Shift+h` for a highlighted screenshot |
| x | `<leader>lh` | Highlight to file | Select code, `Space l h` to save a highlighted screenshot |
| x | `<leader>la` | ASCII snap | Select code, `Space l a` for an ASCII art screenshot |

---

## Obsidian (Notes)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>jj` | Search notes | `Space j j` to fuzzy-search all notes in your vault |
| n | `<leader>jo` | Open Obsidian | `Space j o` to open the Obsidian app |
| n | `<leader>jd` | Daily note | `Space j d` to open/create today's daily note |
| n | `<leader>jy` | Yesterday's note | `Space j y` to open yesterday's daily note |
| n | `<leader>jt` | Tomorrow's note | `Space j t` to open tomorrow's daily note |
| n | `<leader>jg` | List dailies | `Space j g` to browse all daily notes |
| n | `<leader>js` | Search (Obsidian) | `Space j s` to search notes using Obsidian's search |
| n | `<leader>jr` | Rename note | `Space j r` to rename the current note |
| n | `<leader>je` | Extract note | `Space j e` to extract a section into a new note |
| n | `<leader>jl` | Link new note | `Space j l` to create and link a new note |
| n | `<leader>ja` | From template | `Space j a` to create a note from a template |
| n | `<leader>jz` | New note | `Space j z` to create a blank note |
| n | `<leader>jb` | Backlinks | `Space j b` to see all notes linking to this one |
| n | `<leader>jp` | Paste image | `Space j p` to paste an image from clipboard |
| n | `<leader>jc` | Toggle checkbox | `Space j c` to toggle a checkbox in a markdown list |
| n | `<leader>jm` | Toggle checkbox (alt) | `Space j m` alternative checkbox toggle |

---

## Rosavisualmulti (Multi-cursor)

Built on Neovim's native multicursor (0.13): Rosavisualmulti decides where the cursors go and Neovim does the editing, so any normal command, operator, insert, `.` or macro runs at every cursor and lands in a single undo step. A session ends with `<Esc>`, when you switch to another file, or when only one cursor is left.

**Creating cursors**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<C-n>` | Select word under cursor, then each next occurrence | `Ctrl n` on `pedro`, again for the next `pedro` |
| x | `<C-n>` | One line selected: that text becomes the occurrence. Several lines: one cursor per line | `v e` then `Ctrl n` / `V j j` then `Ctrl n` for 3 cursors |
| n | `<C-Down>` / `<C-Up>` | Add a cursor on the line below / above, same column | column editing, ignores the text |
| n | `<leader>kva` | Select every occurrence at once | `Space k v a` |

**Managing cursors**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `n` / `N` | Add the next / previous occurrence | `N` also recovers an occurrence you skipped |
| n | `q` | Skip: drop the current cursor and take the next occurrence | keeps the cursor count |
| n | `Q` | Remove the current cursor, no replacement | lowers the cursor count |
| n | `[` / `]` | Move between the cursors you already have | does not change the list |
| n | `<Esc>` | End the session | |

**Editing at every cursor**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `i` `I` `A` | Insert before / at line start / at line end | what you type shows up live at every cursor |
| n | `a` | Insert after the selected occurrence | `Ctrl n Ctrl n a _old` turns `foo` into `foo_old` |
| n | `c` | Change the selection | |
| n | `d` / `x` | Delete the selection | |
| n | `D` | Delete the whole lines | |
| n | `y` / `p` / `P` | Yank / paste over / paste before | each cursor keeps its own registers |
| n | `gu` / `gU` / `~` | Lowercase / uppercase / toggle case | |
| n | `.` / `@q` | Repeat the last change / run a macro at every cursor | plain Vim keys, nothing to learn |

In column sessions (`<C-Down>` / `<C-Up>` / several visual lines) there is no selected occurrence, so `c`, `d`, `y` and friends stay plain Vim: `cw`, `dd`, `y$`, `>>` run at every cursor.

**Menu and popups**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>kvv` | Action menu. Its entries change depending on whether a session is active | `Space k v v` |
| n | `<leader>kvr` | Rename popup, prefilled with the selected word | select every `pedro`, rewrite it once, all of them change |
| n | `<leader>kva` | Select every occurrence | |

Inside the menu: `/` cursors from a vim regex, `.` normal command, `@` macro, `l` align the cursors, `L` align on a character, `s` surround, `#` number the cursors, `f` follow mode (motions like `w` or `f,` move every cursor), `r` rename.

The lualine mode block shows `ROSAVISUALMULTI` with the live cursor count while a session is active.

**Native keys (work anywhere, no session needed)**

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `Q` | Toggle a cursor where you are | `Q j j Q` then `ciw` |
| x | `Q` | One cursor per selected line | |
| n | `zq{motion}` | A cursor at every target of the motion | `zq*` every match of the word, `zqw` every word |
| n | `<C-LeftMouse>` | Toggle a cursor at the click | |
| n | `g<C-a>` | Ascending number at each cursor | a column of cursors becomes 1, 2, 3 |
| n | `<C-l>` / `gQ` | Clear the cursors / bring the last ones back | |

---

## Rosakit (Language Tools)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>kk` | Rosakit menu | `Space k k` to open the language tools popup |
| n | `<leader>ka` | LSP Actions | `Space k a` to open LSP code actions |
| n | `<leader>kr` | Rosatag rename tag | `Space k r` to rename the tag under the cursor and its pair. Buffer-local: only exists on the filetypes Rosatag attaches to, same as its entry in the `<leader>kk` menu |

---

## Spelling

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>ljj` | Toggle spell | `Space l j j` to enable/disable spell checking |
| n | `<leader>ljp` | Set Portuguese | `Space l j p` to switch spell checking to Portuguese |
| n | `<leader>lje` | Set English | `Space l j e` to switch spell checking to English |
| n | `<leader>ljl` | Spell suggestions | `Space l j l` to see spelling suggestions for the word under cursor |

---

## Lazy (Plugin Manager)

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>Ll` | Lazy | `Space Shift+l l` to open the Lazy plugin manager UI |
| n | `<leader>Lp` | Profile | `Space Shift+l p` to see plugin load times |
| n | `<leader>Lh` | Health | `Space Shift+l h` to run a health check |
| n | `<leader>LH` | Help | `Space Shift+l Shift+h` to open Lazy help |
| n | `<leader>Lb` | Build | `Space Shift+l b` to rebuild plugins |
| n | `<leader>Lc` | Clean | `Space Shift+l c` to remove unused plugins |
| n | `<leader>LC` | Clear | `Space Shift+l Shift+c` to clear the Lazy cache |
| n | `<leader>Lu` | Update | `Space Shift+l u` to update all plugins |
| n | `<leader>Ls` | Sync | `Space Shift+l s` to sync all plugins |
| n | `<leader>Lr` | Restart Rosavim | `Space Shift+l r` restarts and brings back your windows and buffers (native `:restart`) |

---

## Miscellaneous

| Mode | Key | Action | Example |
|:----:|:----|:-------|:--------|
| n | `<leader>lR` | Rosavim | `Space l Shift+r` to run the Rosavim command |
| n | `g<` | Message history | opens every message in the pager, `q` closes it |
| x | `an` / `in` | Select the parent / child treesitter node | `v an an` grows the selection node by node |
| x | `]n` / `[n` | Select the next / previous treesitter node | |
| x | `]N` / `[N` | Grow the selection over the next / previous node | |
| n | `<leader>N` | Notification history | `Space Shift+n` to browse past notifications |
| n | `<leader>.` | Dismiss notification | `Space .` to dismiss the current notification |
| n | `<leader>lxs` | Select Python venv | `Space l x s` to pick a Python virtual environment |
