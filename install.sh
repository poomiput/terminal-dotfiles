#!/usr/bin/env bash
# Symlink the configs in this repo into ~/.config. Anything already there is
# moved aside to <name>.bak-<timestamp> first, never deleted.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"

git -C "$repo" submodule update --init

link() {
  local src="$repo/$1" dst="$HOME/.config/$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok      $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak-$stamp"
    echo "backup  $dst -> $dst.bak-$stamp"
  fi
  ln -s "$src" "$dst"
  echo "linked  $dst"
}

link ghostty/config         ghostty/config
link ghostty/shaders        ghostty/shaders
link starship/starship.toml starship.toml
