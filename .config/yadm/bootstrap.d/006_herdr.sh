if which herdr >/dev/null; then
  echo "${DIVIDER}\n[YADM] Setting up Herdr plugins"
  herdr plugin install paulbkim-dev/vim-herdr-navigation -y \
    || note_failure "herdr plugin install failed"
fi
