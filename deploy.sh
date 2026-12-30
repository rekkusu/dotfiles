#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

# link <source> <destination>
# An existing file that is not our symlink is moved aside, never overwritten.
link() {
  local src=$1 dst=$2

  if [[ -L $dst && $(readlink -f "$dst") == $(readlink -f "$src") ]]; then
    echo "[-] $dst is already linked"
    return
  fi

  if [[ -e $dst || -L $dst ]]; then
    local backup
    backup=$dst.bak.$(date +%Y%m%d%H%M%S)
    mv -nT "$dst" "$backup"
    echo "[!] Moved existing $dst to $backup"
  fi

  ln -srT "$src" "$dst"
  echo "[+] Created symlink of $dst"
}

# zsh needs these for the completion cache and the history file
mkdir -p "$HOME/.config" "$HOME/.cache/zsh" "$HOME/.local/state"

link zshenv "$HOME/.zshenv"
link tmux.conf "$HOME/.tmux.conf"

for config in config/*; do
  link "$config" "$HOME/.config/$(basename "$config")"
done
