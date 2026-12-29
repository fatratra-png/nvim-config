<p align="center">
  <img src="docs/logo.svg" alt="nvim-config" width="420">
</p>

<p align="center">
  My Neovim setup, built on <a href="https://astronvim.com">AstroNvim v6</a>, with first-class support for
  Haxe, OpenFL, Heaps, Nim, V, Scala, Rockstar and LOLCODE on top of the usual web and JVM languages.
</p>

![Editing a plugin file with the neo-tree explorer open](docs/screenshots/editor.png)

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.bak   # keep your old config
git clone https://github.com/fatratra-png/nvim-config ~/.config/nvim
nvim                                   # lazy.nvim installs everything on first launch
```

You need Neovim 0.11+, Git and a [Nerd Font](https://www.nerdfonts.com) in your terminal.
The AstroNvim core comes from my fork, `fatratra-png/astronvim-config`.

To open a single project in [Neovide](https://neovide.dev), with the explorer showing only that folder:

```sh
ln -s ~/.config/nvim/bin/neo ~/.local/bin/neo   # once
cd ~/path/to/project && neo
```

## Languages

| Language | What you get |
| --- | --- |
| Lua, Java, Kotlin, TypeScript, Python, HTML/CSS, Svelte, Tailwind | AstroCommunity packs (LSP, formatter, Tree-sitter) |
| Haxe | vshaxe LSP, Tree-sitter, `:make` on the project's `.hxml`, orange/yellow icons |
| OpenFL / Lime | LSP rooted at `project.xml` (`lime display html5`), `:Openfl test html5`, blue bolt icon |
| Heaps | `:HeapsRun` compiles `compile.hxml` and runs the `.hl` with HashLink, icons for `.hl` and `res/` |
| Nim | AstroCommunity pack, yellow icons for `.nim`, `.nims`, `.nimble`, `nim.cfg` |
| V | v-analyzer LSP, Tree-sitter, blue icons |
| Scala | Metals for Scala/sbt only (Java stays on jdtls), red/orange icons |
| Rockstar | Highlighting for `.rock` (poetic literals included), `:make` runs the file with [`rockstar`](https://github.com/RockstarLang/rockstar), red guitar icon |
| LOLCODE | Highlighting for `.lol`, `:make` runs the file with [`lci`](https://github.com/justinmeza/lci), orange cat icon |

Maven commands are built in: `:Mvn`, `:MvnClean`, `:MvnTest`, `:MvnPackage`, `:MvnInstall`.

## Find anything

![Snacks file picker with a live preview](docs/screenshots/picker.png)

| Keys | Action |
| --- | --- |
| `<Space>ff` / `<Space>fw` / `<Space>fb` | Find files / grep / buffers |
| `<Space>e` · `-` | Toggle neo-tree · open Oil |
| `<Space>lf` or `<Space>cf` | Format the buffer |
| `<Space>ntr` / `<Space>ntf` | Run the nearest test / the file's tests |
| `<Space>nts` / `<Space>nto` | Test summary / test output |
| `:Mason` · `:Lazy` · `:checkhealth` | Manage LSPs and tools · plugins · health |

## Every key is one press away

Press `<Space>` and wait: which-key lists every mapping.

![which-key popup listing the leader mappings](docs/screenshots/whichkey.png)

A full walkthrough (in French) lives in [`CHEATSHEET.md`](CHEATSHEET.md).

## Layout

```
lua/
├── lazy_setup.lua    lazy.nvim bootstrap + AstroNvim options
├── community.lua     AstroCommunity packs
├── config/maven.lua  Maven commands
├── plugins/          astrocore, astroui, astrolsp, user + one file per language
└── polish.lua        autosave + final setup
ftplugin/, syntax/    Rockstar and LOLCODE (no LSP or usable Tree-sitter parser exists)
```

## Notes

- The fork has no Git tags, so versions are not pinned (`pin_plugins = false`) and the core follows the fork's `main`.
- The Kotlin LSP runs on JDK 21 (`~/.jdks/ms-21.0.11`), because its bundled compiler doesn't support Java 25.
- To add Dart or Go, add `{ import = "astrocommunity.pack.dart" }` (or `go`) to `lua/community.lua`, then run `:Lazy sync`.
