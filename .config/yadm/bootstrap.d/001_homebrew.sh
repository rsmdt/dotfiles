if ! which brew > /dev/null && [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if ! which brew > /dev/null; then
  echo "[YADM] Homebrew is not installed, exiting..."
  exit 1
fi

echo "${DIVIDER}\n[YADM] Updating homebrew bundle"
brew bundle --global || note_failure "brew bundle --global left dependencies unmet"
