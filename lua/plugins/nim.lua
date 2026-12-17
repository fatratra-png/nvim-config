-- Nim : LSP et Tree-sitter via le pack AstroCommunity ; ici, les icônes
---@type LazySpec
return {
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsNim = { fg = "#FFE953" }, MiniIconsNimble = { fg = "#F3B320" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = {
        nim = { glyph = "\u{e677}", hl = "MiniIconsNim" },
        nims = { glyph = "\u{e677}", hl = "MiniIconsNimble" },
        nimble = { glyph = "\u{f03d7}", hl = "MiniIconsNimble" },
      },
      filetype = { nim = { glyph = "\u{e677}", hl = "MiniIconsNim" } },
      file = { ["nim.cfg"] = { glyph = "\u{e677}", hl = "MiniIconsNimble" } },
    },
  },
}
