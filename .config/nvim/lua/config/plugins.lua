-- Built-in plugin manager (Neovim 0.12+). Update with :lua vim.pack.update()
vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/mikavilpas/yazi.nvim",
  "https://github.com/sphamba/smear-cursor.nvim",
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/sindrets/diffview.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "rust" },
  callback = function() vim.treesitter.start() end,
})

-- Colorscheme
require("tokyonight").setup()
vim.cmd.colorscheme("tokyonight")

-- Fzf setup
local fzf = require("fzf-lua")
fzf.setup({})
local map = vim.keymap.set
map("n", "<leader><leader>", fzf.files, { desc = "Find files" })
map("n", "<leader>ff", fzf.live_grep, { desc = "Live grep" })
map("n", "<leader>bb", fzf.buffers, { desc = "Buffers" })
map("n", "<leader>fh", fzf.helptags, { desc = "Help tags" })

-- Snack setup (mostly lazygit)
vim.fn.mkdir(vim.fn.stdpath("cache"), "p")
require("snacks").setup({ lazygit = {} })
map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
map("n", "<leader>gl", function() Snacks.lazygit.log() end, { desc = "Lazygit log" })
map("n", "<leader>gf", function() Snacks.lazygit.log_file() end, { desc = "Lazygit file history" })

-- Diffview
map("n", "<leader>gd", "<cmd>DiffviewOpen<cr>", { desc = "Diff view" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "File history (diff)" })
map("n", "<leader>gq", "<cmd>DiffviewClose<cr>", { desc = "Close diff view" })

-- Gitsigns
local gs = require("gitsigns")
gs.setup()
map("n", "]h", function() gs.nav_hunk("next") end, { desc = "Next hunk" })
map("n", "[h", function() gs.nav_hunk("prev") end, { desc = "Prev hunk" })
map("n", "<leader>gp", gs.preview_hunk_inline, { desc = "Preview hunk" })
map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage/unstage hunk" })
map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset hunk" })
map("n", "<leader>gb", gs.blame_line, { desc = "Blame line" })

-- Yazi setup
vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    require("yazi").setup({ open_for_directories = true })
  end,
})
map("n", "<leader>e", function() require("yazi").yazi() end, { desc = "Yazi" })

require("which-key").setup()
require("smear_cursor").setup()
require("nvim-autopairs").setup()
