# dotfiles

Personal dotfiles for a macOS arm64 development machine.

Included configuration:

- zsh and bash startup files
- Git defaults and a global gitignore
- npm registry settings
- Starship and Zed settings
- Homebrew taps, formulae, and casks

## Install

Preview the changes first:

```sh
./install.sh --dry-run
```

Create symlinks into `$HOME`:

```sh
./install.sh
```

The installer links every file under `dotfiles/` into `$HOME`. Existing files are moved to `~/.dotfiles-backup/<timestamp>/` before links are created.

Install Homebrew packages:

```sh
brew bundle --file Brewfile
```

`Notion.app` and `Warp.app` exist in `/Applications` on the source machine, but their Homebrew cask receipts are incomplete. They remain in `Brewfile` so `brew bundle install --file Brewfile` can repair or install them where needed.

## Local-Only Files

Do not commit machine-specific values, shell history, tokens, passwords, signing secrets, or app caches.

Shell values:

```sh
cp ~/.config/shell/private.example.sh ~/.config/shell/private.sh
```

Git identity:

```sh
cp ~/.config/git/user.example.gitconfig ~/.config/git/user.gitconfig
```

Edit the copied files locally. They are ignored by Git.

## Excluded

- `.git-credentials`, `.ssh`, `.gnupg`, `.npm`, and package caches
- shell history and completion dumps
- auth-bearing CLI/app config
- app recent-state files such as Wireshark, Xplist, Flutter, and jgit cache state
