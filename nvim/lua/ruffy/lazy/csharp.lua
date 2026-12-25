return {
  {
    "GustavEikaas/easy-dotnet.nvim",
    ft = { "cs", "csproj", "sln", "slnx" },

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "mfussenegger/nvim-dap",
    },

    config = function()
      local dotnet = require("easy-dotnet")

      dotnet.setup({
        picker = "telescope",

        lsp = {
          enabled = true,
          preload_roslyn = true,
          roslynator_enabled = true,
        },

        diagnostics = {
          default_severity = "error",
          setqflist = true,
        },
      })

      local map = vim.keymap.set
      local opts = { silent = true }

      map("n", "<leader>db", "<cmd>Dotnet build<cr>",
        vim.tbl_extend("force", opts, { desc = "Dotnet build" }))

      map("n", "<leader>dr", "<cmd>Dotnet run<cr>",
        vim.tbl_extend("force", opts, { desc = "Dotnet run" }))

      map("n", "<leader>dt", "<cmd>Dotnet testrunner<cr>",
        vim.tbl_extend("force", opts, { desc = "Dotnet test runner" }))

      map("n", "<leader>dd", "<cmd>Dotnet debug<cr>",
        vim.tbl_extend("force", opts, { desc = "Dotnet debug" }))

      map("n", "<leader>ds", "<cmd>Dotnet solution select<cr>",
        vim.tbl_extend("force", opts, { desc = "Select solution" }))
    end,
  },
}
