-- OpenFL / Lime : LSP Haxe branché sur project.xml, commande :Openfl, icônes
local function project_root(source)
  return vim.fs.root(source, { "project.xml", "Project.xml", "Project.hxp" })
end

---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      config = {
        haxe_language_server = {
          root_dir = function(bufnr, on_dir)
            local root = project_root(bufnr)
              or vim.fs.root(bufnr, function(name) return name:match "%.hxml$" ~= nil end)
              or vim.fs.root(bufnr, ".git")
            if root then on_dir(root) end
          end,
          before_init = function(_, config)
            local root = config.root_dir
            if config.init_options.displayArguments or not root then return end
            if project_root(root) == root and vim.fn.executable "lime" == 1 then
              -- `lime display` imprime le .hxml équivalent au projet
              local out = vim.system({ "lime", "display", "html5" }, { cwd = root, text = true }):wait()
              if out.code == 0 then
                local hxml = vim.fn.stdpath "cache" .. "/openfl-" .. vim.fn.sha256(root):sub(1, 12) .. ".hxml"
                vim.fn.writefile(vim.split(out.stdout, "\n"), hxml)
                config.init_options.displayArguments = { hxml }
                return
              end
              vim.notify("lime display a échoué :\n" .. out.stderr, vim.log.levels.WARN)
            end
            local hxml = vim.fs.find(function(name) return name:match "%.hxml$" ~= nil end, { path = root, limit = 1 })[1]
            if hxml then config.init_options.displayArguments = { hxml } end
          end,
        },
      },
    },
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      commands = {
        Openfl = {
          function(args)
            local root = project_root(0)
            if not root then return vim.notify("Aucun project.xml OpenFL trouvé", vim.log.levels.ERROR) end
            vim.cmd(("botright split | lcd %s | terminal openfl %s"):format(vim.fn.fnameescape(root), args.args))
          end,
          nargs = "+",
          desc = "openfl <build|test|run|clean|update> <cible> depuis la racine du projet",
          complete = function(lead, line)
            local words = #vim.split(line, "%s+") <= 2 and { "build", "test", "run", "clean", "update", "display" }
              or { "html5", "hl", "neko", "linux", "windows", "mac", "android", "ios" }
            return vim.tbl_filter(function(w) return vim.startswith(w, lead) end, words)
          end,
        },
      },
    },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { highlights = { init = { MiniIconsOpenfl = { fg = "#29B6F6" } } } },
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = { hxp = { glyph = "\u{f0241}", hl = "MiniIconsOpenfl" } },
      file = {
        ["project.xml"] = { glyph = "\u{f0241}", hl = "MiniIconsOpenfl" },
        ["Project.xml"] = { glyph = "\u{f0241}", hl = "MiniIconsOpenfl" },
      },
    },
  },
}
