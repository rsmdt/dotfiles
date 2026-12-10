start_launch_service() {
  if ! which "$1" >/dev/null; then
    echo "[YADM] $1 is not installed, skipping"
  elif [ -f "$2" ]; then
    echo "[YADM] $1 service already registered, skipping"
  else
    echo "[YADM] Starting $1 (macOS will ask for Accessibility access)"
    "$1" --start-service || note_failure "$1 --start-service failed"
  fi
}

echo "${DIVIDER}\n[YADM] Tiling window manager (yabai, skhd)"
if confirm "Do you wish to install the tiling window manager?"; then
  brew install asmvik/formulae/yabai asmvik/formulae/skhd \
    || note_failure "tiling window manager install failed"

  start_launch_service yabai "$HOME/Library/LaunchAgents/com.asmvik.yabai.plist"
  start_launch_service skhd "$HOME/Library/LaunchAgents/com.koekeishiya.skhd.plist"
fi
