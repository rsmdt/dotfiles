if [ ! -d ~/.config/tmux/plugins/tpm ]; then
  echo "${DIVIDER}\n[YADM] Tmux setup"
  git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm \
    || note_failure "tpm clone failed"
fi
