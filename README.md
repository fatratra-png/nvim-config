# nvim — AstroNvim v6

Configuration basée sur AstroNvim v6, avec le core installé depuis ton fork
`fatratra-png/astronvim-config`.

Guide de prise en main complet : [`CHEATSHEET.md`](CHEATSHEET.md).

## Structure

- `lua/lazy_setup.lua` — bootstrap lazy.nvim + options AstroNvim
- `lua/community.lua` — packs AstroCommunity (lua, java, kotlin, typescript,
  python, html/css, svelte, tailwind, nim, scala)
- `lua/plugins/` — personnalisations (astrocore, astroui, astrolsp, user)
- `lua/config/maven.lua` — commandes Maven
- `lua/plugins/haxe.lua` — Haxe : LSP (vshaxe), coloration Tree-sitter, `:make`
  sur le `.hxml` du projet, icônes orange/jaune
- `lua/plugins/openfl.lua` — OpenFL/Lime : LSP branché sur `project.xml`
  (`lime display html5`), `:Openfl test html5`, icône éclair bleue
- `lua/plugins/heaps.lua` — Heaps : `:HeapsRun` (compile `compile.hxml` puis
  lance le `.hl` avec HashLink), icônes `.hl` et dossier `res/`
- `lua/plugins/nim.lua` — icônes Nim jaunes (`.nim`, `.nims`, `.nimble`, `nim.cfg`)
- `lua/plugins/v.lua` — langage V : LSP v-analyzer, Tree-sitter, icônes bleues
- `lua/plugins/scala.lua` — Metals limité à Scala/sbt (Java reste à jdtls),
  icônes rouges/orange
- `lua/polish.lua` — autosave + setup final

## Raccourcis utiles

- `<Space>e` neo-tree · `-` Oil
- `<Space>ff` fichiers · `<Space>fw` grep · `<Space>fb` buffers (snacks picker)
- `<Space>lf` ou `<Space>cf` formater le buffer
- `<Space>ntr` test le plus proche · `<Space>ntf` tests du fichier ·
  `<Space>nts` résumé · `<Space>nto` sortie
- `:Mvn`, `:MvnClean`, `:MvnTest`, `:MvnPackage`, `:MvnInstall`, ...
- `:Mason` gérer les LSP/outils · `:Lazy` gérer les plugins · `:checkhealth`

## Notes

- Le fork n'a pas de tags Git : pas de pin de version (`pin_plugins = false`),
  le core suit `main` du fork.
- Le LSP Kotlin tourne avec le JDK 21 (`~/.jdks/ms-21.0.11`) car son
  compilateur embarqué ne supporte pas Java 25.
- Pour ajouter Dart/Go : ajouter `{ import = "astrocommunity.pack.dart" }` (ou
  `go`) dans `lua/community.lua`, puis `:Lazy sync`.
- Ancienne config sauvegardée dans `~/.config/nvim.bak-2026-11-19`.
