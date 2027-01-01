# dotfiles

Config for bash, Neovim, tmux and Alacritty, linked into `$HOME` with [GNU Stow](https://www.gnu.org/software/stow/).

## Install

```bash
git clone https://github.com/pimpeters/dotfiles.git ~/dotfiles
cd ~/dotfiles
mkdir -p ~/.config
stow --target="$HOME" .
```

Create `~/.config` first, as shown. Otherwise Stow links the whole directory to this repo, and every app writes its config here.

Stow stops if a file already exists, for example the default `~/.bashrc`. Move it out of the way and run `stow` again.

To remove the links, run `stow --target="$HOME" --delete .` from the repo.

## Dependencies

| For | Needs |
|---|---|
| Setup | `git`, `stow`, `curl` |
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
