-- LOLCODE : détection .lol et icônes ; coloration dans syntax/, `:make` dans ftplugin/
---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = { filetypes = { extension = { lol = "lolcode" } } },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsLolcode = { fg = "#FF9F1C" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = { lol = { glyph = "\u{f011b}", hl = "MiniIconsLolcode" } },
      filetype = { lolcode = { glyph = "\u{f011b}", hl = "MiniIconsLolcode" } },
    },
  },
}
