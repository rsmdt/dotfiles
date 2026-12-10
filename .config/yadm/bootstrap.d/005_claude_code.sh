if ! which claude >/dev/null; then
  echo "${DIVIDER}\n[YADM] Installing Claude Code CLI"
  curl -fsSL https://claude.ai/install.sh | sh || note_failure "Claude Code install failed"
  PATH="$HOME/.local/bin:$PATH"
fi

if which claude >/dev/null; then
  echo "${DIVIDER}\n[YADM] Setting up Claude Code plugins"
  claude plugin marketplace add rsmdt/the-startup
  for plugin in team@the-startup start@the-startup frontend-design@claude-plugins-official greptile@claude-plugins-official; do
    claude plugin install "$plugin"
    claude plugin update "$plugin"
  done
fi
