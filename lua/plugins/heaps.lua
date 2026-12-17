-- Heaps : compiler et lancer le jeu avec HashLink, icônes
---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      commands = {
        HeapsRun = {
          function(args)
            local is_hxml = function(name) return name:match "%.hxml$" ~= nil end
            local root = vim.fs.root(0, is_hxml)
            if not root then return vim.notify("Aucun .hxml trouvé", vim.log.levels.ERROR) end
            local hxml = args.args ~= "" and args.args
              or (vim.uv.fs_stat(root .. "/compile.hxml") and "compile.hxml")
              or vim.fs.basename(vim.fs.find(is_hxml, { path = root, limit = 1 })[1])
            local out
            for _, line in ipairs(vim.fn.readfile(root .. "/" .. hxml)) do
              out = out or line:match "^%-%-?hl%s+(%S+%.hl)"
            end
            if not out then
              return vim.notify(hxml .. " ne produit pas de bytecode HashLink (-hl xxx.hl)", vim.log.levels.ERROR)
            end
            vim.cmd(
              ("botright split | lcd %s | terminal haxe %s && hl %s"):format(
                vim.fn.fnameescape(root),
                vim.fn.shellescape(hxml),
                vim.fn.shellescape(out)
              )
            )
          end,
          nargs = "?",
          complete = "file",
          desc = "Compile le .hxml (compile.hxml par défaut) puis lance le .hl avec HashLink",
        },
      },
    },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsHeaps = { fg = "#FF5E3A" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = { hl = { glyph = "\u{f1b2}", hl = "MiniIconsHeaps" } },
      directory = { res = { glyph = "\u{f024f}", hl = "MiniIconsHeaps" } },
    },
  },
}
