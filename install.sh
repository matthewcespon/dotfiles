#!/usr/bin/env bash
# symlink the dotfiles in this repo into $HOME. Safe to re-run.
set -euo pipefail

# add new dotfiles here, as paths relative to the repo (and to $HOME).
files=(
  .tmux.conf
)

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

for file in "${files[@]}"; do
  src="$repo/$file"
  dest="$HOME/$file"

  if [[ ! -e "$src" ]]; then
    echo "missing in repo: $src" >&2
    exit 1
  fi

  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    echo "ok      $dest"
    continue
  fi

  # keep anything already there instead of overwriting it.
  if [[ -e "$dest" || -L "$dest" ]]; then
    backup="$dest.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "backup  $dest -> $backup"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "linked  $dest -> $src"
done
