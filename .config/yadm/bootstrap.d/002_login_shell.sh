BREW_ZSH="$(brew --prefix)/bin/zsh"

if [ -x "$BREW_ZSH" ]; then
  current_shell=$(dscl . -read "/Users/$(id -un)" UserShell | sed 's/^UserShell: //')
  if [ "$current_shell" != "$BREW_ZSH" ]; then
    echo "${DIVIDER}\n[YADM] Setting $BREW_ZSH as the login shell"
    if ! grep -qxF "$BREW_ZSH" /etc/shells; then
      echo "$BREW_ZSH" | sudo tee -a /etc/shells > /dev/null \
        || note_failure "could not add $BREW_ZSH to /etc/shells"
    fi
    chsh -s "$BREW_ZSH" || note_failure "chsh failed; login shell is still $current_shell"
  fi
fi
