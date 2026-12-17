-- Haxe : LSP vshaxe, `:make` sur le .hxml du projet, icônes aux couleurs de Haxe
---@type LazySpec
return {
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "haxe_language_server" })
    end,
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      config = {
        haxe_language_server = {
          -- Racine = dossier qui contient un .hxml (sinon le dépôt Git)
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, function(name) return name:match "%.hxml$" ~= nil end)
              or vim.fs.root(bufnr, ".git")
            if root then on_dir(root) end
          end,
        },
      },
    },
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      -- Le pack AstroCommunity déclare ce parseur en tier 4, que nvim-treesitter refuse d'installer
      treesitter = { ensure_installed = { "haxe" } },
      autocmds = {
        treesitter_haxe = {
          {
            event = "User",
            pattern = "TSUpdate",
            desc = "Déclare le parseur Haxe auprès de nvim-treesitter",
            callback = function()
              require("nvim-treesitter.parsers").haxe = {
                tier = 3,
                install_info = {
                  url = "https://github.com/vantreeseba/tree-sitter-haxe",
                  revision = "a25faf5efa842502a326ec803cfbe5a442a11e7c",
                  queries = "queries",
                },
              }
            end,
          },
        },
        haxe_make = {
          {
            event = "FileType",
            pattern = "haxe",
            desc = "`:make` compile le premier .hxml trouvé à la racine du projet",
            callback = function(args)
              local root = vim.fs.root(args.buf, function(name) return name:match "%.hxml$" ~= nil end)
              if not root then return end
              local hxml = vim.fs.find(function(name) return name:match "%.hxml$" ~= nil end, { path = root, limit = 1 })[1]
              vim.bo[args.buf].makeprg = ("cd %s && haxe %s"):format(vim.fn.shellescape(root), vim.fn.shellescape(hxml))
              vim.bo[args.buf].errorformat = "%f:%l: characters %c-%*\\d : %m,%f:%l: lines %*\\d-%*\\d : %m"
            end,
          },
        },
      },
    },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = {
      highlights = {
        init = {
          MiniIconsHaxe = { fg = "#F68712" },
          MiniIconsHxml = { fg = "#FBC707" },
        },
      },
    },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = {
        hx = { glyph = "\u{e666}", hl = "MiniIconsHaxe" },
        hxml = { glyph = "\u{e666}", hl = "MiniIconsHxml" },
      },
      filetype = { haxe = { glyph = "\u{e666}", hl = "MiniIconsHaxe" } },
      file = { ["haxelib.json"] = { glyph = "\u{f03d7}", hl = "MiniIconsHaxe" } },
    },
  },
}
