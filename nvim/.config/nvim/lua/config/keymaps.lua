-- VS Code shortcuts on top of LazyVim defaults.
-- Ghostty rewrites Cmd+<key> to Meta (ESC <key>), so <M-x> below == Cmd+x.
-- The Ghostty side lives in ghostty/.config/ghostty/config.
local map = vim.keymap.set
local all = { "n", "v", "i" }

map(all, "<M-p>", function() Snacks.picker.files() end, { desc = "Go to file (Cmd+P)" })
-- Cmd+Shift+P arrives as <M-C>: ESC P is the DCS prefix and tmux would eat it
map(all, "<M-C>", function() Snacks.picker.commands() end, { desc = "Command palette (Cmd+Shift+P)" })
map(all, "<M-F>", function() Snacks.picker.grep() end, { desc = "Search in files (Cmd+Shift+F)" })
map(all, "<M-b>", function() Snacks.explorer() end, { desc = "Toggle explorer (Cmd+B)" })
map(all, "<M-G>", function() Snacks.lazygit() end, { desc = "Source control (Cmd+Shift+G)" })
map(all, "<M-.>", vim.lsp.buf.code_action, { desc = "Quick fix (Cmd+.)" })

map("n", "<M-/>", "gcc", { remap = true, desc = "Toggle comment (Cmd+/)" })
map("v", "<M-/>", "gc", { remap = true, desc = "Toggle comment (Cmd+/)" })
map("i", "<M-/>", "<C-o>gcc", { remap = true, desc = "Toggle comment (Cmd+/)" })

-- Alt+Up/Down move line: reuse LazyVim's <A-k>/<A-j>
map(all, "<M-Up>", "<A-k>", { remap = true, desc = "Move line up" })
map(all, "<M-Down>", "<A-j>", { remap = true, desc = "Move line down" })

map("n", "<F12>", function() Snacks.picker.lsp_definitions() end, { desc = "Go to definition (F12)" })
map("n", "<S-F12>", function() Snacks.picker.lsp_references() end, { desc = "References (Shift+F12)" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol (F2)" })
