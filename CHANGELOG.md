# Changelog

The extension's version has Kurt's major and minor number, since 0.9.0 (up to 0.8.6 it had its own numbers; each of
those releases says which Kurt it comes with); the patch number is the extension's own (0.12.1 comes with Kurt 0.12.0).

## 0.14.1 (2026-12-12)

- Comes with Kurt 0.14.1.

- VS Code: the language server checks only the Kurt documents shown in a tab, not those VS Code opens in the
  background (diff views, other extensions).
- Emacs: `binder` and `nested` are highlighted as keywords (`kurt-mode.el` had them as one string, `"binder nested"`).

## 0.14.0 (2026-12-11)

- Comes with Kurt 0.14.0.

- `notation` is a keyword (Kurt 0.14: `notation SHAPE POWERS` declares every operator, `infix`, `prefix`,
  `postfix`, `brackets` and `arity` are its short forms), in the grammars of VS Code, Emacs, Vim and
  highlight.js. `list` is no keyword any more and is out of them.
- Mixfix symbols such as set.kurt's `f : A → B` (`notation _:_→_ 25 25`) need nothing new in the grammars
  (they mark keywords, strings, comments, numbers and variables, no operators). The hover on `:` or `→`
  comes from Kurt's language server: the shape, where it is declared, and how its `inline` reads it.

## 0.13.1 (2026-11-11)

- Comes with Kurt 0.13.1.

- The time of a line in the hover has a stopwatch (⏱, U+23F1) instead of the wrist watch of the `$(watch)` icon.

## 0.13.0 (2026-11-02)

- Comes with Kurt 0.13.0 (its keywords and `kurt.py`).

## 0.12.1 (2026-10-30)

- Comes with Kurt 0.12.0 (only the extension changed).

- The status item: hovering it shows the server and its version, its state ("Running: no problems",
  the problems a link to the Problems view), how many Kurt files are open and how many lines are
  checked, a link to restart, and the options as checkboxes: **Pause Kurt** (stops the language
  server until unticked), **Hover boxes** and **Heat map**, each with a short explanation. A
  click on the item still opens the menu (now with Pause/Resume).

- A check that takes longer than 1.5 s shows a progress toast: a blue bar, the file, the
  percentage, and Cancel.

- The hover of a line also shows the time and the search steps of that line (the profile of the last
  check).

- Switching the heat map on or off no longer restarts the server.

## 0.12.0 (2026-10-30)

- Comes with Kurt 0.12.0 (its keywords and `kurt.py`).

## 0.11.0 (2026-10-26)

- Comes with Kurt 0.11.0.

- `bool` is no keyword any more (Kurt 0.10: `prop`) -- out of the grammars of VS Code, Emacs, Vim
  and highlight.js.

## 0.10.0 (2026-10-20)

- Comes with Kurt 0.10.0.

- The status bar counts errors and warnings only, not the hints ("not used", shown faded), and a
  click on "Kurt: N problems" opens the Problems view (before: the server's output).

- Fixed: a restart of the server with the Output panel (or a file outside the workspace) active
  skipped the workspace's `.venv` and took `kurt` on PATH -- the first workspace folder counts then.

- "Kurt: Show Version" shows which `kurt.py` runs (from Kurt 0.10 on): its path and its SHA-256, and
  where the extension found it (bundled, `.venv`, `PATH`, the setting). The sync compares the first
  line of `kurt --version` only.

- `highlightjs/kurt.js`: Kurt for highlight.js -- code blocks ```` ```kurt ```` in reveal.js, Marp,
  and web pages (README, "Slides and web pages"); in the keyword check with the grammars.

- For Kurt 0.10: the keyword `prop` (Kurt's `bool` is `prop` from 0.10 on; `bool` stays highlighted
  for files of 0.9), and the first proof of the README with `load propositional` and `prop`.

## 0.9.0 (2026-10-16)

- Comes with Kurt 0.9.0.

- The extension is **Kurt Proof Language**, `harmeling.kurt-lang` (as the Python package
  `kurt-lang`): the VS Code Marketplace keeps the ID and the display name of a removed extension
  for good, and `harmeling.kurt` ("Kurt", uploaded 2026-10-10) was removed by mistake. Nothing
  else changes: the language `kurt`, the settings `kurt.*`, the commands. Uninstall the old
  `harmeling.kurt` (from a `.vsix`), or two servers check each file -- the extension offers to.
  The file of a release is `kurt-lang.vsix` (was `kurt.vsix`).
- The reasons start at a column that fits the file: `kurt.reasons.column` is `"auto"` by default,
  two after the 95th percentile of the widths of the lines with a reason (at least 20; one long
  line doesn't move them); a number is a fixed column, as before (42 is Kurt's own).

## 0.8.3

- The ID is `harmeling.kurt` again (0.8.2 was `harmeling.kurt-lang`: uninstall that one). Until it
  is on the VS Code Marketplace, install `kurt.vsix` from the GitHub release with `code
  --install-extension kurt.vsix`.

## 0.8.2

- The extension's ID is now `harmeling.kurt-lang` (as the Python package `kurt-lang`): the
  Marketplace no longer accepts `harmeling.kurt`. Its name is still **Kurt**, its settings `kurt.*`.
- A new icon: the logo "⊢kurt" (the turnstile: "proves"), in Inconsolata (`scripts/make_icon.py`).
- The Marketplace page is a README for VS Code only (`extension/README.md`).

## 0.8.1

- The extension is now **Kurt** (`harmeling.kurt`), formerly "Kurt Syntax".
- It comes with Kurt 0.8.0 (`kurt.py`, run with Python 3.10 or newer) and uses it when no Kurt is
  installed (`kurt.server.importStrategy`, `kurt.server.python`); **Kurt: Show Version** says which
  Kurt runs. It is updated with each release of Kurt.
- All errors of a file, not only the first (`kurt.allErrors`; with Kurt 0.8.1 or newer).
- The reasons aligned at a column (`kurt.reasons.column`), line numbers on for `.kurt` files.
- Hover shows the certificate of a line, with links to the lines it uses; a line without one says
  what it is (an axiom, a claim, ...).
