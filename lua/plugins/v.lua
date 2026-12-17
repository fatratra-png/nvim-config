-- Langage V : LSP v-analyzer, Tree-sitter, icônes
---@type LazySpec
return {
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "v_analyzer" })
    end,
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = { treesitter = { ensure_installed = { "v" } } },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsVlang = { fg = "#5D87BF" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = {
        v = { glyph = "\u{e6ac}", hl = "MiniIconsVlang" },
        vsh = { glyph = "\u{e6ac}", hl = "MiniIconsVlang" },
      },
      filetype = { v = { glyph = "\u{e6ac}", hl = "MiniIconsVlang" } },
      file = { ["v.mod"] = { glyph = "\u{f03d7}", hl = "MiniIconsVlang" } },
    },
  },
}
