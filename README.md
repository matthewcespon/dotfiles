# dotfiles

My config files, symlinked into `$HOME` so that edits here apply directly.

## What's here

| File | Links to | What it configures |
| --- | --- | --- |
| `.tmux.conf` | `~/.tmux.conf` | tmux: vi copy mode, mouse, pane keys, Catppuccin theme, plugins |

## Install

```sh
git clone https://github.com/matthewcespon/dotfiles.git ~/code/dotfiles
cd ~/code/dotfiles
./install.sh
```

For each file in its `files` list, `install.sh`:

- creates a symlink from `$HOME` to the file in this repo
- skips it if the correct link already exists, so it is safe to re-run
- renames anything else in the way to `<file>.bak.<timestamp>` first

It only creates links. It does not install tmux or its plugins. If you move the
repo, run it again to fix the links.

### Add a dotfile

1. Move the file into this repo, keeping its path relative to `$HOME`.
2. Add that path to `files` in `install.sh`.
3. Run `./install.sh`.

## tmux (.tmux.conf)

Plugins are managed by [TPM](https://github.com/tmux-plugins/tpm), which has to be
installed separately:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Then start tmux and press `prefix + I` to install the plugins. The fzf-based plugins
also need [fzf](https://github.com/junegunn/fzf), and SessionX is set to use
[zoxide](https://github.com/ajeetdsouza/zoxide).

Reload after changing the config:

```sh
tmux source-file ~/.tmux.conf
```

Main keys (the prefix is `Ctrl+b`):

| Keys | Action |
| --- | --- |
| `Alt + h/j/k/l` | Move between panes |
| `prefix + H/J/K/L` | Resize panes (repeatable) |
| `prefix + [` | Copy mode: `v` to select, `y` to copy |
| `prefix + p` | Floating pane (Floax) |
| `prefix + o` | Session manager (SessionX) |
| `prefix + Ctrl+s` / `Ctrl+r` | Save / restore sessions (Resurrect) |
