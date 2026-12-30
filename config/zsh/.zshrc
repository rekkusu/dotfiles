# sheldon loads the rest of the config, so it must be found before that
path=($HOME/.local/bin $HOME/.cargo/bin $path)

if (( $+commands[sheldon] )); then
  eval "$(sheldon source)"
else
  echo "sheldon is not installed: https://sheldon.cli.rs" >&2
fi
