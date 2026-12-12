-- Built-in plugin manager (Neovim 0.12+). Update with :lua vim.pack.update()
vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/mikavilpas/yazi.nvim",
  "https://github.com/sphamba/smear-cursor.nvim",
})

local fzf = require("fzf-lua")
fzf.setup({})

local map = vim.keymap.set
map("n", "<leader><leader>", fzf.files, { desc = "Find files" })
map("n", "<leader>ff", fzf.live_grep, { desc = "Live grep" })
map("n", "<leader>bb", fzf.buffers, { desc = "Buffers" })
map("n", "<leader>fh", fzf.helptags, { desc = "Help tags" })

require("which-key").setup()

-- Only the lazygit module of snacks is used; other modules stay disabled.
-- snacks writes its lazygit theme to stdpath("cache") but doesn't create it.
vim.fn.mkdir(vim.fn.stdpath("cache"), "p")
require("snacks").setup({ lazygit = {} })
map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
map("n", "<leader>gl", function() Snacks.lazygit.log() end, { desc = "Lazygit log" })
map("n", "<leader>gf", function() Snacks.lazygit.log_file() end, { desc = "Lazygit file history" })

vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    require("yazi").setup({ open_for_directories = true })
  end,
})

map("n", "<leader>e", function() require("yazi").yazi() end, { desc = "Yazi" })

require("smear_cursor").setup()
