return {
  -- Git signs, blame and individual hunks
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },

    opts = {
      current_line_blame = false,
      signs_staged_enable = true,

      on_attach = function(bufnr)
        local gs = require("gitsigns")

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, {
            buffer = bufnr,
            silent = true,
            desc = desc,
          })
        end

        -- Navigate changes
        map("n", "]c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Next Git change")

        map("n", "[c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Previous Git change")

        -- Hunk actions
        map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
        map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")

        -- Git blame
        map("n", "<leader>gb", function()
          gs.blame_line({ full = true })
        end, "Git blame line")

        -- Toggle inline blame
        map("n", "<leader>gB",
          gs.toggle_current_line_blame,
          "Toggle inline blame")
      end,
    },
  },

  -- Full Git interface (Magit-like)
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "sindrets/diffview.nvim",
    },

    opts = {
      integrations = {
        telescope = true,
        diffview = true,
      },
    },

    keys = {
      {
        "<leader>gg",
        "<cmd>Neogit<cr>",
        desc = "Git status",
      },
    },
  },

  -- Traditional side-by-side Git diffs
  -- Remove this entry if already declared elsewhere.
  {
    "sindrets/diffview.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewFileHistory",
    },

    keys = {
      {
        "<leader>gd",
        "<cmd>DiffviewOpen<cr>",
        desc = "Git diff",
      },
      {
        "<leader>gh",
        "<cmd>DiffviewFileHistory %<cr>",
        desc = "File history",
      },
      {
        "<leader>gH",
        "<cmd>DiffviewFileHistory<cr>",
        desc = "Repository history",
      },
      {
        "<leader>gc",
        "<cmd>DiffviewClose<cr>",
        desc = "Close Git diff",
      },
    },
  },
}
