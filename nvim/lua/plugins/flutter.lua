return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = {},
      },
    },
  },
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup({
        lsp = {
          color = {
            enabled = true,
          },
          on_attach = function(_, bufnr)
            local opts = { buffer = bufnr }
            vim.keymap.set("n", "<leader>rf", "<cmd>FlutterRun<CR>", opts)
            vim.keymap.set("n", "<leader>rq", "<cmd>FlutterQuit<CR>", opts)
            vim.keymap.set("n", "<leader>rh", "<cmd>FlutterHotReload<CR>", opts)
          end,
        },
      })
    end,
  },
}
