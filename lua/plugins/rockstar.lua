-- Rockstar : détection .rock et icônes ; coloration dans syntax/, `:make` dans ftplugin/
---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = { filetypes = { extension = { rock = "rockstar" } } },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsRockstar = { fg = "#E5383B" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = { rock = { glyph = "\u{f02c4}", hl = "MiniIconsRockstar" } },
      filetype = { rockstar = { glyph = "\u{f02c4}", hl = "MiniIconsRockstar" } },
    },
  },
}
