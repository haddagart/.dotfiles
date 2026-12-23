local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ── Leader key ────────────────────────────────────────────────────────────────
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ── Escape ────────────────────────────────────────────────────────────────────
keymap("i", "jk", "<Esc>", opts)                        -- exit insert mode

-- ── File operations ───────────────────────────────────────────────────────────
keymap("n", "<leader>w", "<cmd>w<CR>", opts)            -- save
keymap("n", "<leader>q", "<cmd>q<CR>", opts)            -- quit window
keymap("n", "<leader>Q", "<cmd>qa<CR>", opts)           -- quit all

-- ── Window splits ─────────────────────────────────────────────────────────────
keymap("n", "<leader>sv", "<cmd>vsplit<CR>", opts)      -- split vertical (like VSCode)
keymap("n", "<leader>sh", "<cmd>split<CR>", opts)       -- split horizontal
keymap("n", "<leader>se", "<cmd>wincmd =<CR>", opts)    -- equalize split sizes
keymap("n", "<leader>sx", "<cmd>close<CR>", opts)       -- close current split

-- ── Window navigation ─────────────────────────────────────────────────────────
keymap("n", "<C-h>", "<C-w>h", opts)                    -- move left
keymap("n", "<C-j>", "<C-w>j", opts)                    -- move down
keymap("n", "<C-k>", "<C-w>k", opts)                    -- move up
keymap("n", "<C-l>", "<C-w>l", opts)                    -- move right

-- ── Buffer navigation ─────────────────────────────────────────────────────────
keymap("n", "<Tab>", "<cmd>bnext<CR>", opts)            -- next buffer (like Ctrl+Tab)
keymap("n", "<S-Tab>", "<cmd>bprevious<CR>", opts)      -- prev buffer
keymap("n", "<leader>bd", "<cmd>bdelete<CR>", opts)     -- close buffer (like closing a tab)

-- ── Line movement ─────────────────────────────────────────────────────────────
keymap("n", "<A-j>", "<cmd>m .+1<CR>==", opts)          -- move line down (like Alt+Down in VSCode)
keymap("n", "<A-k>", "<cmd>m .-2<CR>==", opts)          -- move line up
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)         -- move selection down
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)         -- move selection up

-- ── Indenting ─────────────────────────────────────────────────────────────────
keymap("v", "<", "<gv", opts)                           -- keep selection after indent
keymap("v", ">", ">gv", opts)

-- ── Search ────────────────────────────────────────────────────────────────────
keymap("n", "<leader>/", "<cmd>nohlsearch<CR>", opts)   -- clear search highlight
keymap("n", "n", "nzzzv", opts)                         -- keep cursor centered on next match
keymap("n", "N", "Nzzzv", opts)

-- ── Clipboard ─────────────────────────────────────────────────────────────────
keymap("x", "<leader>p", '"_dP', opts)                  -- paste without overwriting register
keymap("n", "x", '"_x', opts)                           -- delete char without yanking

-- ── Misc ──────────────────────────────────────────────────────────────────────
keymap("n", "<leader>+", "<C-a>", opts)                 -- increment number
keymap("n", "<leader>-", "<C-x>", opts)                 -- decrement number
