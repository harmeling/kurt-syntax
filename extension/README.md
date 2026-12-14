# Kurt for VS Code

[Kurt](https://www.kurt-lang.org) is a proof language in which a proof is readable, structured and
automatically checked. Each line states one claim, and Kurt tells you right away why it holds or
which premise is missing. Kurt is made for the reader of a proof, whether the proof comes from a
person or a machine. It is developed by Stefan Harmeling (TU Dortmund).

- *Checking as you type.* Each line of a proof is checked while you type, and its reason appears
  at its end (`; by 3(4)`).
- *Errors at their lines.* Errors and `todo`s are marked at their lines. The editor shows all errors
  of a file, not only the first.
- *Hover.* Hovering over a line shows its certificate, with links to the lines it uses. On a theorem
  at the top level it also shows what the theorem rests on: axioms, definitions and `todo`s. On the
  `:` or `→` of `f : A → B` it says which mixfix symbol this is and how it is read.
- *Completion.* Completion knows the state at the cursor. In a proof it offers the goal, after
  `load` the theories.
- *Input.* The extension has highlighting, snippets and LaTeX-style input (`\forall` → `∀`).

The extension is new and not completely tested. Please report what doesn't work at
<https://github.com/harmeling/kurt-syntax/issues>.

## Install

- In VS Code, open the Extensions view (Cmd+Shift+X, or Ctrl+Shift+X), search for "Kurt" and
  install "Kurt Proof Language" by harmeling.
- On the command line, run `code --install-extension harmeling.kurt-lang`.

An older extension "Kurt" (`harmeling.kurt`), installed from a `.vsix` file, must be uninstalled.
Otherwise two servers check each file. The extension says so when it finds the older one. A `.kurt`
file is checked as soon as you open it. Only Python 3.10 or newer has to be installed.

## A first proof

Save this as `first.kurt`:

```
load propositional
prop A, B
use A implies B
use A
B
```

The last line gets its reason, `; by 3(4)`. It follows by the rule of line 3 from the fact of
line 4. If you delete line 4, the last line is marked as an error.

## Which Kurt runs

The extension comes with Kurt, the single file `kurt.py`. If there is an installed Kurt, the
extension uses it first. It looks in this order:

1. the setting `kurt.server.path`,
2. `.venv/bin/kurt` in a trusted workspace (`.venv\Scripts\kurt.exe` on Windows),
3. `kurt` on `PATH`, for example after `pip install kurt-lang`,
4. the `kurt.py` that comes with the extension, run with `python3` (`py -3` on Windows).

The setting `kurt.server.python` names another Python for the last case. With the setting
`kurt.server.importStrategy` set to `useBundled`, the extension takes its own Kurt first. The
command "Kurt: Show Version" says which Kurt runs.

## Commands and settings

The status bar shows whether Kurt is running and how many errors are open. The Command Palette has
"Kurt:" commands to restart the server, check the current file, select an executable, show the Kurt
version and open the server output.

The settings control the trusted theory paths, strict mode, all errors, checking while typing, the
reasons, extra command arguments and protocol tracing. With `kurt.allErrors` off, the editor shows
only the first error, as `kurt` on the command line does. The reasons are controlled by
`kurt.inlayHints.enabled` and `kurt.reasons.column`. The column is `"auto"`, which fits the file,
or a number. The hover popup is a feature of VS Code, not of Kurt. The setting
`"editor.hover.enabled": false` turns it off. The command "Show Hover" (`Ctrl+K Ctrl+I`, or
`Cmd+K Cmd+I` on macOS) then still shows it.

## Troubleshooting

If nothing is checked, run the command "Kurt: Show Server Output". If Python isn't found, set
`kurt.server.python`. VS Code started from the Dock may have a different `PATH` than a terminal. If
an installed `kurt` isn't found for this reason, use "Kurt: Select Kurt Executable" or set
`kurt.server.path`.

The line `[Error] Server process exited with code 0.` in that output is not an error. It means that
the server was stopped on purpose and started again right after, for example after a change of a
setting, or after an extension was installed or uninstalled. Kurt's server ends with code 0 only
when it is asked to (`shutdown`). The status bar says whether a server runs ("Kurt ✓").
