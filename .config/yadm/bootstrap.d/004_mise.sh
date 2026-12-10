if which mise >/dev/null; then
  echo "${DIVIDER}\n[YADM] Installing tools via mise (https://mise.jdx.dev)"
  MISE_CONFIG="$XDG_CONFIG_HOME/mise/config.toml"
  mise trust "$MISE_CONFIG" || note_failure "mise trust failed for $MISE_CONFIG"
  mise install || note_failure "mise install failed"
fi
