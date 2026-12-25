require("xeno").setup({
  background = "#000000",
  accent = "#d9a340",
  properties = {
    contrast = 0.0,
    variation = 0.0,
    chroma = 0.0,
    lightness = 0.0,
  },
  transparent = false,
  foreground = "#f0f0f0",
  _custom_colors = {
    gold = "#d9a340"
  },
  highlights = {
    syntax = {
      Conditional = {
        fg = "@gold.300",
        bold = true
      },
      Repeat = {
        fg = "@gold.300",
        bold = true
      },
      Property = {
        fg = "@foreground.200"
      },
      Comment = {
        italic = true,
        fg = "@foreground.800"
      },
      Keyword = {
        fg = "@gold.300",
        bold = true
      },
      Operator = {
        fg = "@foreground.600"
      },
      ["@lsp.typemod.property.declaration"] = {
        link = "@property"
      },
      ["@property"] = {
        link = "Property"
      },
      ["@lsp.mod.declaration"] = {
        clear = true
      },
      ["@lsp.type.keyword"] = {
        link = "@keyword"
      },
      ["@keyword"] = {
        link = "Keyword"
      },
      ["@lsp.type.type"] = {
        link = "@type"
      },
      ["@type"] = {
        link = "Type"
      },
      ["@lsp.type.function"] = {
        link = "@function"
      },
      ["@function"] = {
        link = "Function"
      },
      ["@lsp.type.property"] = {
        link = "@property"
      },
      ["@lsp.type.variable"] = {
        link = "@variable"
      },
      ["@variable"] = {
        link = "Variable"
      },
      ["@punctuation.delimiter"] = {
        link = "Punctuation"
      },
      Punctuation = {
        fg = "@foreground.700"
      },
      ["@punctuation.bracket"] = {
        link = "Punctuation"
      },
      ["@punctuation"] = {
        link = "Punctuation"
      },
      ["@operator"] = {
        link = "Operator"
      },
      ["@constructor"] = {
        fg = "@foreground.400"
      },
      ["@constant.builtin"] = {
        fg = "@gold.300",
        bold = true
      },
      ["@constant"] = {
        fg = "@foreground.400"
      },
      ["@boolean"] = {
        link = "Boolean"
      },
      ["@number"] = {
        link = "Number"
      },
      ["@string.escape"] = {
        fg = "@foreground.300"
      },
      ["@string"] = {
        link = "String"
      },
      ["@variable.parameter"] = {
        fg = "@foreground.100"
      },
      ["@variable.builtin"] = {
        fg = "@foreground.200",
        bold = true
      },
      ["@function.builtin"] = {
        fg = "@foreground.100",
        bold = true
      },
      ["@keyword.import"] = {
        link = "Keyword"
      },
      ["@keyword.operator"] = {
        link = "Operator"
      },
      ["@keyword.repeat"] = {
        link = "Repeat"
      },
      ["@keyword.conditional"] = {
        link = "Conditional"
      },
      ["@keyword.function"] = {
        link = "Keyword"
      },
      ["@keyword.return"] = {
        link = "Keyword"
      },
      String = {
        fg = "@foreground.500"
      },
      Number = {
        fg = "@foreground.500"
      },
      Function = {
        fg = "@foreground.100",
        bold = true
      },
      Type = {
        fg = "@foreground.400"
      },
      Boolean = {
        fg = "@foreground.500"
      },
      Variable = {
        fg = "@foreground.100",
        bold = true
      }
    },
    editor = {
      MatchParen = {
        fg = "@gold.300",
        bold = true
      },
      CursorLine = {
        bg = {
          __xeno_opaque = true,
          opacity = 0.04,
          fg = "@foreground.600"
        }
      },
      Visual = {
        bg = {
          __xeno_opaque = true,
          opacity = 0.12,
          fg = "@foreground.400"
        }
      },
      CursorLineNr = {
        fg = "@gold.300",
        bold = true
      }
    }
  },
})
vim.g.colors_name = "mono-gold"
