-- nvim-lspconfig provides server defaults; enable the ones you have installed.
vim.lsp.config("lua_ls", {
  settings = { Lua = { workspace = { library = vim.api.nvim_get_runtime_file("", true) } } },
})
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust_analyzer"] = {
      check = { command = "clippy" },
    },
  },
})
vim.lsp.enable({ "lua_ls", "rust_analyzer" })

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    -- 0.12 already maps grn (rename), gra (code action), grr (references), K (hover)
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("<leader>cf", vim.lsp.buf.format, "Format buffer")

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then return end
    vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
  end,
})
