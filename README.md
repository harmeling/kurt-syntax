# Kurt for VS Code, Emacs and Vim

Editor support for [Kurt](https://www.kurt-lang.org), a proof language in which a proof is
readable, structured and automatically checked. Each line states one claim, and Kurt tells you
right away, line by line, why it holds or which premise is missing. Kurt is made for the reader of
a proof, whether the proof comes from a person or a machine. It is developed by Stefan Harmeling
(TU Dortmund).

- each line of a proof is checked as you type, and its reason appears at its end (`; by 3(4)`)
- errors and `todo`s are marked at their lines -- all errors of a file, not only the first
- hover shows the certificate of a line, with links to the lines it uses; on a theorem at the top level also what it rests on (axioms, definitions, `todo`s); on the `:` or `→` of `f : A → B` (a mixfix symbol, Kurt 0.14) what that symbol is and how it is read
- completion knows the state at the cursor: in a proof, its goal; after `load`, the theories
- highlighting, snippets, and LaTeX-style input (`\forall` → `∀`)

**Status: early, not completely tested.** The VS Code extension has been tried on macOS, Emacs
(Eglot) and Neovim (0.10 or newer) briefly; expect rough edges, and please report what doesn't
work at <https://github.com/harmeling/kurt-syntax/issues>.

## VS Code

The extension **Kurt Proof Language** (`harmeling.kurt-lang`) is on the
[VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=harmeling.kurt-lang): search for
**Kurt** in the Extensions view, or `code --install-extension harmeling.kurt-lang`. Or install the file
`kurt-lang.vsix` of the [latest release](https://github.com/harmeling/kurt-syntax/releases/latest) from the command line:

```sh
curl -LO https://github.com/harmeling/kurt-syntax/releases/latest/download/kurt-lang.vsix
code --install-extension kurt-lang.vsix
```

To try a build that isn't released: the CI run of a commit (Actions) has `kurt-lang.vsix` under
"Artifacts"; or `npm install && npm run package` in a checkout makes `kurt-lang-VERSION.vsix`.

Open a `.kurt` file: it is checked right away. (An older `harmeling.kurt` from a `.vsix` must be
uninstalled: the Marketplace keeps the ID and the name of a removed extension, so the extension is
`harmeling.kurt-lang` now, see the CHANGELOG.)

The Marketplace shows `extension/README.md`, a shorter version of this section.

**Which Kurt runs.** The extension comes with Kurt (the single file `kurt.py`, run with Python 3.10
or newer -- only Python has to be installed). An installed Kurt is used first, if there is one:

1. the setting `kurt.server.path`;
2. `.venv/bin/kurt` in a trusted workspace (`.venv\Scripts\kurt.exe` on Windows);
3. `kurt` on `PATH` (e.g. after `pip install kurt-lang`);
4. else the `kurt.py` that comes with the extension, with `python3` (`py -3` on Windows; the
   setting `kurt.server.python` names another one).

`kurt.server.importStrategy` = `useBundled` takes the extension's own Kurt first. **Kurt: Show
Version** says which Kurt runs. The extension is updated with each release of Kurt.

The status bar shows whether the server is running and how many Kurt diagnostics are open. The
Command Palette has actions to restart the server, check the current file, select an executable,
show the Kurt version, and open the server output. Settings control trusted theory paths, strict
mode, all errors (`kurt.allErrors`; off: only the first, as `kurt` on the command line),
check-on-type, the reasons (`kurt.inlayHints.enabled`, `kurt.reasons.column`: `"auto"`, fitting the file, or a column), extra command
arguments, and protocol tracing. Settings that change the server restart it automatically.

**Hover.** This is plain VS Code, not a Kurt setting: `"editor.hover.enabled": false` turns off
the hover popup that appears on mouse-over; with it off, **Show Hover** (`Ctrl+K Ctrl+I`, or
`Cmd+K Cmd+I` on macOS) still shows the certificate of the line under the cursor on demand.

To build it yourself: `npm install`, then `npm run package`.

## Emacs

Put `kurt-mode.el` and `replacements.json` in the same directory on your load path, then add `(require 'kurt-mode)` to your configuration. The mode provides highlighting, comments, basic block indentation, and the same symbol replacements. When `kurt` is on `PATH`, the mode registers `kurt --lsp` with the built-in Eglot client and starts it automatically. Set `kurt-enable-eglot` to `nil` to disable that, or customize `kurt-lsp-command` when the executable has another path. Line numbers are on, since the reasons refer to lines by number; set `kurt-line-numbers` to `nil` to turn them off.

## Vim and Neovim

Use this repository as a plugin, for example with Vim's native packages by cloning it below `~/.vim/pack/plugins/start/kurt-syntax`, or below Neovim's configured plugin directory. Filetype detection, highlighting, comments, and four-space indentation are included.

Neovim 0.8 or newer starts `kurt --lsp` automatically through its built-in client. Set `vim.g.kurt_lsp_enabled = 0` before loading the plugin to disable it. These optional globals configure the client:

```lua
vim.g.kurt_server_path = '/path/to/kurt'
vim.g.kurt_server_extra_args = {}
vim.g.kurt_theory_paths = { '/path/to/trusted/theories' }
vim.g.kurt_strict = false
vim.g.kurt_check_on_type = true
vim.g.kurt_inlay_hints = true   -- the reasons at the ends of the lines
vim.g.kurt_all_errors = true    -- all errors of a file, not only the first
vim.g.kurt_line_numbers = 1     -- (also in Vim)
```

The reasons appear as inlay hints (Neovim 0.10 or newer), `K` on a line shows its reason with its certificate, and `<C-x><C-o>` completes with the state at the cursor (in a proof: its goal).

Classic Vim continues to use the syntax and filetype support without LSP.

## Slides and web pages (highlight.js, reveal.js)

`highlightjs/kurt.js` is Kurt for [highlight.js](https://highlightjs.org), which reveal.js, Marp and
many static sites use: code blocks marked ```` ```kurt ```` are highlighted. In reveal.js, with
markdown slides:

```html
<script src="dist/reveal.js"></script>
<script src="plugin/markdown/markdown.js"></script>
<script src="plugin/highlight/highlight.js"></script>
<script src="kurt.js"></script>   <!-- this repository's highlightjs/kurt.js -->
<script>
  Reveal.initialize({
    plugins: [RevealMarkdown, RevealHighlight],
    highlight: { beforeHighlight: hljs => hljs.registerLanguage('kurt', hljsDefineKurt) }
  });
</script>
```

On a page with highlight.js alone, load `kurt.js` after it: it registers `kurt` itself. In Node:
`hljs.registerLanguage('kurt', require('./highlightjs/kurt.js'))`. The keywords are checked against
Kurt's with the grammars (`npm run check`).

## Troubleshooting

`kurt --version` and `kurt --lsp` must work in the environment launched by the editor. GUI editors often have a different `PATH` from a terminal; select the executable explicitly in VS Code, customize `kurt-lsp-command` in Emacs, or set `vim.g.kurt_server_path` in Neovim. VS Code's **Kurt: Show Server Output** command and `kurt.trace.server` setting show startup and protocol details.

## Keeping pace with Kurt

Every day, and on its "Run workflow" button (Actions, **Sync with Kurt**), the workflow `sync.yml`
looks for a newer release of Kurt. If there is one, `scripts/sync-kurt-lang.sh` takes its keywords
and its `kurt.py` from the public repository at that release, checks them (`npm run check`, the
build, the bundled Kurt checks a proof), and makes a new version of the extension, which
`release.yml` releases (a GitHub release with `kurt-lang.vsix`; the VS Code Marketplace and Open VSX
once switched on). If a check fails -- a new keyword that the hand-written grammars
(`syntaxes/kurt.tmLanguage.json`, `kurt-mode.el`, `syntax/kurt.vim`) don't cover yet -- nothing is
released and GitHub sends an email; fix them, then press the button. The extension's version is
Kurt's (since 0.9.0): a change of the extension alone comes out with Kurt's next release.

`python3 scripts/check_editor_support.py` compares all three editor definitions with a Kurt
checkout (`KURT_LANG_PATH`, else `../kurt-lang-dev` or `../kurt-lang`) and fails if a current
command is missing.
