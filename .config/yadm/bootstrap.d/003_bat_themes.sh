if which bat >/dev/null; then
  echo "${DIVIDER}\n[YADM] Installing bat syntax themes"
  BAT_THEMES_DIR="$(bat --config-dir)/themes"
  mkdir -p "$BAT_THEMES_DIR"
  for theme in tokyonight_moon tokyonight_day; do
    curl -fsSL -o "$BAT_THEMES_DIR/$theme.tmTheme" \
      "https://raw.githubusercontent.com/folke/tokyonight.nvim/main/extras/sublime/$theme.tmTheme" \
      || note_failure "failed to download bat theme '$theme'"
  done
  bat cache --build
  bat --list-themes | grep -qx tokyonight_moon \
    || note_failure "bat theme 'tokyonight_moon' missing after cache build"
fi
