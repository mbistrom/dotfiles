# Martin's dotfiles

Zsh and Git configuration for macOS, Debian / Ubuntu and RHEL / Alma / Rocky.

## Install

You need Git, and on macOS also [Homebrew](https://brew.sh). On Linux you need `sudo` rights.

```bash
git clone https://github.com/mbistrom/dotfiles.git ~/.dotfiles && ~/.dotfiles/bootstrap.sh
```

The repo must be located in `~/.dotfiles`.

`bootstrap.sh` is safe to run more than once. It:

1. Symlinks `.zshrc`, `.gitconfig` and `update-zsh-plugins` into your home directory. Existing files are renamed to `<name>.backup.<timestamp>`.
2. Installs Git, Zsh (on Linux) and [eza](https://github.com/eza-community/eza). If eza isn't available, plain `ls` is used.
3. Installs or updates the Zsh plugins [fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting) and [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions).
4. Makes Zsh the default shell.

> [!NOTE]
> `.gitconfig` contains my name and email. Change them if you use this repo yourself.

## Update

```bash
~/.dotfiles/update.sh
```

This pulls the latest version and runs `bootstrap.sh` again. It never overwrites local changes: if they conflict with the update, it stops.

To update only the Zsh plugins, run `~/.local/bin/update-zsh-plugins`.

## What's in here

| Path | Contents |
| --- | --- |
| `.zshrc` | Prompt with Git branch, vi key bindings, history search with the arrow keys |
| `.gitconfig` | Git name and email |
| `aliases.d/` | Aliases, such as `ll`, and `update` for macOS and Homebrew updates |
| `functions.d/` | Functions, such as `phpserver [port]`, which serves the current directory with PHP in Docker |
| `.local/bin/` | Scripts |

To add your own aliases or functions, put a file ending in `.zsh` in `aliases.d/` or `functions.d/`. Other files are ignored.
