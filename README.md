# Kurt for VS Code, Emacs and Vim

Editor support for [Kurt](https://www.kurt-lang.org), a proof language in which a proof is
readable, structured and automatically checked. Each line states one claim, and Kurt tells you
right away, line by line, why it holds or which premise is missing. Kurt is made for the reader of
a proof, whether the proof comes from a person or a machine. It is developed by Stefan Harmeling
(TU Dortmund).

- *Checking as you type.* Each line of a proof is checked while you type, and its reason appears
  at its end (`; by 3(4)`).
- *Errors at their lines.* Errors and `todo`s are marked at their lines. The editor shows all errors
  of a file, not only the first.
- *Hover.* Hovering over a line shows its certificate, with links to the lines it uses. On a theorem
  at the top level it also shows what the theorem rests on: axioms, definitions and `todo`s. On the
  `:` or `→` of `f : A → B` it says which mixfix symbol this is and how it is read.
- *Completion.* Completion knows the state at the cursor. In a proof it offers the goal, after
  `load` the theories.
- *Input.* The editors have highlighting, snippets and LaTeX-style input (`\forall` → `∀`).

The editor support is new and not completely tested. The VS Code extension was tried on macOS,
Emacs (Eglot) and Neovim (0.10 or newer) only briefly. Please report what doesn't work at
<https://github.com/harmeling/kurt-syntax/issues>.

## VS Code

The extension "Kurt Proof Language" (`harmeling.kurt-lang`) is on the
[VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=harmeling.kurt-lang). Search for
"Kurt" in the Extensions view, or run `code --install-extension harmeling.kurt-lang`. You can also
install the file `kurt-lang.vsix` of the [latest release](https://github.com/harmeling/kurt-syntax/releases/latest)
from the command line:

```sh
curl -LO https://github.com/harmeling/kurt-syntax/releases/latest/download/kurt-lang.vsix
code --install-extension kurt-lang.vsix
```

A build that isn't released is in the CI run of its commit (Actions), as `kurt-lang.vsix` under
"Artifacts". In a checkout, `npm install && npm run package` makes `kurt-lang-VERSION.vsix`.

A `.kurt` file is checked as soon as you open it. An older extension `harmeling.kurt`, installed
from a `.vsix` file, must be uninstalled first. The extension's ID is `harmeling.kurt-lang`
because the Marketplace keeps the ID and the name of a removed extension (see the CHANGELOG). The
Marketplace shows `extension/README.md`, a shorter version of this section.

The extension comes with Kurt, the single file `kurt.py`, which runs with Python 3.10 or newer.
So only Python has to be installed. If there is an installed Kurt, the extension uses it first. It
looks in this order:

1. the setting `kurt.server.path`,
2. `.venv/bin/kurt` in a trusted workspace (`.venv\Scripts\kurt.exe` on Windows),
3. `kurt` on `PATH`, for example after `pip install kurt-lang`,
4. the `kurt.py` that comes with the extension, run with `python3` (`py -3` on Windows).

The setting `kurt.server.python` names another Python for the last case. With the setting
`kurt.server.importStrategy` set to `useBundled`, the extension takes its own Kurt first. The
command "Kurt: Show Version" says which Kurt runs. The extension is updated with each release of
Kurt.

The status bar shows whether the server is running and how many Kurt diagnostics are open. The
Command Palette has commands to restart the server, check the current file, select an executable,
show the Kurt version and open the server output. The settings control the trusted theory paths,
strict mode, all errors, checking while typing, the reasons, extra command arguments and protocol
tracing. With `kurt.allErrors` off, the editor shows only the first error, as `kurt` on the command
line does. The reasons are controlled by `kurt.inlayHints.enabled` and `kurt.reasons.column`. The
column is `"auto"`, which fits the file, or a number. A change of a setting that the server uses
restarts the server.

The hover popup that appears on mouse-over is a feature of VS Code, not of Kurt. The setting
`"editor.hover.enabled": false` turns it off. The command "Show Hover" (`Ctrl+K Ctrl+I`, or
`Cmd+K Cmd+I` on macOS) then still shows the certificate of the line under the cursor. To build
the extension yourself, run `npm install`, then `npm run package`.

## Emacs

Put `kurt-mode.el` and `replacements.json` in the same directory on your load path, then add
`(require 'kurt-mode)` to your configuration. The mode provides highlighting, comments, basic block
indentation and the same symbol replacements. When `kurt` is on `PATH`, the mode registers
`kurt --lsp` with the built-in Eglot client and starts it automatically. Set `kurt-enable-eglot` to
`nil` to turn that off. When the executable has another path, customize `kurt-lsp-command`. Line
numbers are on, since the reasons refer to lines by number. Set `kurt-line-numbers` to `nil` to
turn them off.

## Vim and Neovim

Use this repository as a plugin. With Vim's native packages, clone it below
`~/.vim/pack/plugins/start/kurt-syntax`. With Neovim, clone it below the configured plugin
directory. The plugin has filetype detection, highlighting, comments and an indentation of four
spaces.

Neovim 0.8 or newer starts `kurt --lsp` automatically through its built-in client. To turn this
off, set `vim.g.kurt_lsp_enabled = 0` before the plugin is loaded. These optional globals configure
the client:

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

The reasons appear as inlay hints in Neovim 0.10 or newer. The key `K` on a line shows its reason
with its certificate. The keys `<C-x><C-o>` complete with the state at the cursor, in a proof with
its goal. Classic Vim uses the syntax and filetype support without the language server.

## Slides and web pages (highlight.js, reveal.js)

The file `highlightjs/kurt.js` adds Kurt to [highlight.js](https://highlightjs.org), which
reveal.js, Marp and many static sites use. It highlights code blocks marked ```` ```kurt ````. In
reveal.js with Markdown slides, load it like this:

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

On a page with highlight.js alone, load `kurt.js` after it. It then registers `kurt` itself. In
Node, call `hljs.registerLanguage('kurt', require('./highlightjs/kurt.js'))`. The command
`npm run check` checks its keywords against Kurt's, together with the grammars.

## Troubleshooting

The commands `kurt --version` and `kurt --lsp` must work in the environment that the editor
starts. Editors started from the desktop often have a different `PATH` from a terminal. Then
select the executable explicitly in VS Code, customize `kurt-lsp-command` in Emacs, or set
`vim.g.kurt_server_path` in Neovim. In VS Code, the command "Kurt: Show Server Output" and the
setting `kurt.trace.server` show the details of the start and of the protocol.

## Keeping pace with Kurt

The workflow `sync.yml` looks for a newer release of Kurt every day, and when its "Run workflow"
button is pressed (Actions, "Sync with Kurt"). If there is a newer release, the script
`scripts/sync-kurt-lang.sh` takes its keywords and its `kurt.py` from the public repository at that
release. It checks them with `npm run check`, the build and a proof checked by the bundled Kurt.
Then it makes a new version of the extension, which the workflow `release.yml` releases. A release
is a GitHub release with `kurt-lang.vsix`. The VS Code Marketplace and Open VSX get it once they
are switched on.

A check fails when Kurt has a new keyword that the grammars written by hand don't cover yet
(`syntaxes/kurt.tmLanguage.json`, `kurt-mode.el`, `syntax/kurt.vim`). Then nothing is released and
GitHub sends an email. Fix the grammars, then press the button again. The extension has the version
of Kurt, so a change of the extension alone comes out with Kurt's next release. The script
`python3 scripts/check_editor_support.py` compares all three editor definitions with a Kurt
checkout and fails if a current command is missing. It takes the checkout from `KURT_LANG_PATH`,
else from `../kurt-lang-dev` or `../kurt-lang`.
