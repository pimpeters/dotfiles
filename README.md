# dotfiles

Config for bash, Neovim, tmux and Alacritty, linked into `$HOME`.

## Install

```bash
git clone https://github.com/pimpeters/dotfiles.git ~/git/dotfiles
mkdir -p ~/.config
ln -s ~/git/dotfiles/.bashrc ~/.bashrc
ln -s ~/git/dotfiles/.config/{alacritty,nvim,tmux} ~/.config/
```

`ln` reports `File exists` and skips the link if something is already there, for example the default `~/.bashrc`. Move it out of the way and run that line again.

To remove a link, use `rm` without a trailing slash, for example `rm ~/.config/nvim`. The files in the repo stay.

## Dependencies

| For | Needs |
|---|---|
| Setup | `git`, `curl` |
| Terminal | Alacritty, tmux, `xclip` (X11 clipboard), Lilex Nerd Font |
| Neovim | Neovim 0.12+ |
| Treesitter parsers | `tree-sitter` CLI 0.26.1+ (not from npm), `tar`, a C compiler |
| Search | `ripgrep`, optionally `fd` |
| Language servers and formatters (Mason) | Node.js with npm, Go, PHP, `unzip` |
| Godot (optional) | `nc` |

Neovim installs its plugins, parsers and language servers on first start.

## Local overrides

Machine-specific settings go in these files, which are not tracked:

| File | Loaded by |
|---|---|
| `~/.bashrc.local` | `.bashrc` |
| `~/.config/alacritty/alacritty.local.toml` | Alacritty |
| `~/.config/tmux/tmux.local.conf` | tmux |
