return {
  {
    "stevearc/aerial.nvim",
    cmd = {
      "AerialToggle",
      "AerialOpen",
      "AerialClose",
      "AerialInfo",
    },

    opts = {
      backends = { "lsp", "treesitter" },

      layout = {
        default_direction = "left",
        min_width = 35,
        max_width = 40,
        resize_to_content = false,
      },

      attach_mode = "global",
      close_on_select = false,

      filter_kind = false,

      show_guides = true,
    },

    keys = {
      {
        "<leader>o",
        "<cmd>AerialToggle!<CR>",
        desc = "Toggle code outline",
      },
      {
        "[o",
        "<cmd>AerialPrev<CR>",
        desc = "Previous symbol",
      },
      {
        "]o",
        "<cmd>AerialNext<CR>",
        desc = "Next symbol",
      },
    },
  },
}
