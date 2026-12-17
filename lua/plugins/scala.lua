-- Scala : nvim-metals via le pack AstroCommunity ; ici, le périmètre et les icônes
---@type LazySpec
return {
  -- Le pack attache aussi Metals aux fichiers Java : on laisse Java à jdtls
  { "scalameta/nvim-metals", ft = function() return { "scala", "sbt" } end },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsScala = { fg = "#E8412C" }, MiniIconsSbt = { fg = "#FF8A50" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = {
        scala = { glyph = "\u{e737}", hl = "MiniIconsScala" },
        sc = { glyph = "\u{e737}", hl = "MiniIconsScala" },
        sbt = { hl = "MiniIconsSbt" },
      },
      filetype = { scala = { glyph = "\u{e737}", hl = "MiniIconsScala" }, sbt = { hl = "MiniIconsSbt" } },
    },
  },
}
