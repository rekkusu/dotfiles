#!/bin/bash
# Copy the configs of Windows applications to the Windows side
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! $(uname -r) =~ WSL ]]; then
  echo "Nothing to do"
  exit
fi

if [[ -z ${WINHOME:-} ]]; then
  WINHOME=$(wslpath "$(cd /mnt/c && cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')")
fi

if [[ ! -d $WINHOME ]]; then
  echo "[!] Windows home directory not found: '$WINHOME'" >&2
  exit 1
fi

src=wsl/wezterm/wezterm.lua
dst=$WINHOME/.config/wezterm/wezterm.lua

if cmp -s "$src" "$dst"; then
  echo "[-] $dst is up to date"
  exit
fi

mkdir -p "$(dirname "$dst")"
if [[ -e $dst ]]; then
  cp "$dst" "$dst.bak"
  echo "[!] Saved existing $dst to $dst.bak"
fi
cp "$src" "$dst"
echo "[+] Copied $dst"
