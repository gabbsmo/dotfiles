# dotfiles

Terminal configs for people who never learned vi or emacs keys and don't want to.

## Licensing

Some files contain code from elsewhere as of 2026-12-03, under these licenses:

- .bashrc: GPLv3 or later, from Debian's `/etc/skel/.bashrc` (bash package)
- .nanorc: GPLv3 or later, from nano's `sample.nanorc`
- .zshrc:  Expat, from Debian's `newuser.zshrc.recommended`
- HSTR snippet in .bashrc and .zshrc: Apache-2.0

Because of this, the project is licensed under GPLv3. Files derived from Debian defaults keep the license of their origin.

Copyright (C) 2026 Gabriel Smoljar

## Who is this for?

You'll get the most out of this if you:

- Come from Windows and expect **notepad.exe-style shortcuts** (Ctrl+C/V, Ctrl+F, F3, Shift+Arrows) in the terminal too.
- Use **Debian with GNOME Terminal** and Bash (the defaults here assume both).
- Write code on a **Swedish keyboard** and are tired of reaching for AltGr to type `\ [ ] { }`.

The goal is that the same key does the same thing in the shell, less / man, tmux, and the editor.

## Keyboard shortcuts

✓ = works there. "tmux" means tmux copy mode (enter it with F2).

| Shortcut                | Action                                          | Shell | less / man | tmux | micro | nano | VSCodium |
|-------------------------|-------------------------------------------------|:-----:|:----------:|:----:|:-----:|:----:|:--------:|
| F1                      | Help (toggles the status bar in tmux)           |   ✓²  |     ✓      |  ✓   |   ✓   |  ✓   |          |
| F2                      | Toggle tmux copy mode                           |   ✓²  |     ✓²     |  ✓   |       |      |          |
| Alt+G                   | List key bindings                               |   ✓²  |            |  ✓   |   ✓   |      |          |
| Alt+X                   | Cut command line to clipboard                   |   ✓   |            |      |       |      |          |
| Ctrl+R                  | Interactive history search (hstr or fzf)        |   ✓   |            |      |       |      |          |
| Ctrl+X Ctrl+E           | Edit command line in `$EDITOR` (runs on exit!)  |   ✓   |            |      |       |      |          |
| Tab / Shift+Tab         | Cycle completions                               |   ✓   |            |      |       |      |          |
| Ctrl+Space              | List completions                                |   ✓   |            |      |       |      |          |
| Ctrl+Left / Ctrl+Right  | Jump word (add Shift to select)                 |   ✓   |     ✓      |  ✓   |   ✓   |  ✓   |    ✓     |
| Ctrl+W, Ctrl+Backspace¹ | Delete word backwards                           |   ✓   |     ✓      |  ✓   |   ✓   |      |          |
| Ctrl+Delete             | Delete word forwards                            |   ✓   |     ✓      |      |   ✓   |  ✓   |    ✓     |
| Ctrl+U                  | Clear command line / delete line                |   ✓   |            |      |   ✓   |  ✓   |    ✓     |
| Ctrl+F                  | Search (regex in less, tmux, micro)             |       |     ✓      |  ✓   |   ✓   |  ✓   |    ✓     |
| Ctrl+Alt+F              | Search (literal / backwards in less)            |       |     ✓      |  ✓   |   ✓   |      |          |
| F3 / Shift+F3           | Next / previous match                           |       |     ✓      |  ✓   |   ✓   |  ✓   |    ✓     |
| Shift+Arrows            | Select text                                     |       |            |  ✓   |   ✓   |  ✓   |    ✓     |
| Alt+Drag                | Rectangular selection                           |   ✓²  |            |  ✓   |       |      |          |
| Ctrl+C                  | Copy selection / Cancel                         |   ✓   |     ✓      |  ✓   |   ✓   |  ✓   |    ✓     |
| Ctrl+Shift+V            | Paste (via the terminal)                        |   ✓   |     ✓      |  ✓   |   ✓   |  ✓   |          |
| Ctrl+X / Ctrl+V         | Cut / paste                                     |       |            |      |   ✓   |  ✓   |    ✓     |
| Ctrl+H                  | Replace                                         |       |            |      |   ✓   |  ✓   |    ✓     |
| Ctrl+G                  | Go to line                                      |       |     ✓      |      |   ✓   |  ✓   |    ✓     |
| Ctrl+\\ / Ctrl+å        | Toggle comment                                  |       |            |      |   ✓   |  ✓   |    ✓     |
| Shift+Alt+Down          | Duplicate line                                  |       |            |      |   ✓   |      |    ✓     |
| Ctrl+D / Ctrl+Alt+D     | Add / skip multi-cursor                         |       |            |      |   ✓   |      |    ✓     |
| Ctrl+L                  | Remove multi-cursor                             |       |            |      |   ✓   |      |    ✓     |
| Ctrl+Z / Ctrl+Y         | Undo / redo                                     |       |            |      |   ✓   |  ✓   |    ✓     |
| Ctrl+Q                  | Quit                                            |       |     ✓      |  ✓   |   ✓   |  ✓   |          |

¹ GNOME Terminal sends Ctrl+Backspace as Ctrl+H. [keyd](https://github.com/rvaiya/keyd) remaps it to Ctrl+W there; see [.config/keyd/app.conf](.config/keyd/app.conf).

² Only inside tmux.

## Swenglish keyboard layout

[.config/xkb](.config/xkb/) adds a Swedish layout where Å Ä Ö type `\ [ ]` (`/ { }` with Shift). Å Ä Ö are still on AltGr.

## Install

Copy or symlink the files into `$HOME`.

Most packages are in the Debian repositories:

```sh
sudo apt install tmux micro hstr   # or fzf instead of hstr
```

`xclip`, which the clipboard shortcuts rely on, usually comes preinstalled with the default Debian desktop. If it's missing, install it too.

`tmux` and `micro` are optional but highly recommended:

- **tmux** gives you copy mode (F2): select text with Shift+Arrows or the mouse, search with Ctrl+F, and copy with Ctrl+C. It works on any output, including `less` and `man`. Without it there is no keyboard selection outside the editor.
- **micro** is set as `$EDITOR`. Unlike nano it uses the system clipboard, reads from a pipe, and can rebind nearly every key. nano works with this config but has fewer of the shortcuts.

### Start tmux with the terminal

tmux has to be running for the tmux shortcuts to work. Set your terminal to start it in every new window and tab. In GNOME Terminal, open Preferences, select your profile, go to the Command tab, turn on "Run a custom command instead of my shell", and enter:

```sh
tmux new-session
```

Each window and tab gets its own session, and the session is closed when you close the window or tab.

### Persistent (SSH) sessions and tmux nesting

> Beware: I have not tested my setup with remote server administration at all.

This config uses tmux to improve the terminal, not to keep sessions alive. `destroy-unattached` ends a session as soon as you detach. That makes your terminal emulator work "as usual". For sessions that survive a dropped SSH connection, you can use something like [dtach](https://github.com/crigler/dtach).

Avoid running tmux inside tmux, for example over SSH to a machine that also uses this config. The outer tmux catches F1, F2, Alt+G and the mouse before the inner one gets them.

### keyd (GNOME on Debian Trixie)

`keyd` is only needed to make Ctrl+Backspace delete a word in GNOME Terminal. The Debian Trixie package (2.5.0) ships a GNOME extension that Trixie's GNOME Shell doesn't support, so GNOME users need to [install keyd from source](https://github.com/rvaiya/keyd). It also needs a root config in `/etc/keyd/default.conf`; see the comments in [.config/keyd/app.conf](.config/keyd/app.conf).

## PowerShell (Windows)

[Microsoft.PowerShell_profile.ps1](.config/powershell/Microsoft.PowerShell_profile.ps1) brings Alt+X (cut line) and Ctrl+U (clear line) to PowerShell, and shows predictions as a list. On Windows, copy it to the path in `$PROFILE`. On Linux, PowerShell 7 picks it up from `~/.config/powershell` once it's copied to `$HOME` like the other files.

## Alternatives I tried

These are kept for reference only.

- **[.blerc](.blerc)**: config for [ble.sh](https://github.com/akinomyoga/ble.sh), a readline replacement with Shift selection, multi-line editing (Alt+Enter) and interactive menus. Most of the config turns off its default colors and auto-popups. To try it, uncomment the `source` line in [.bashrc](.bashrc). I stopped using it because Shift selection only works at the Bash prompt and not in other prompts like `less` search or tmux's command prompt. Living without it keeps every prompt the same.
- **[.zshrc](.zshrc)**: I switched back to Bash because its tab completions in Debian are more complete. The config adds Ctrl+R (hstr), Ctrl+X Ctrl+E and word jumps with Ctrl/Alt+Arrows to match [.bashrc](.bashrc).

## Copy changes to repo

```sh
cp --parents -vrt git/dotfiles .bashrc .bash_aliases .lesskey .inputrc .nanorc .tmux.conf .zshrc .blerc .config/micro/settings.json .config/micro/bindings.json .config/keyd/app.conf .config/xkb/symbols/swenglish .config/xkb/rules/evdev.xml .config/VSCodium/User/keybindings.json .config/VSCodium/User/settings.json .config/powershell/Microsoft.PowerShell_profile.ps1
```

## Contributing

I don't expect this project to blow up, but small PRs with bug fixes or portability improvements (e.g. macOS support) are welcome.