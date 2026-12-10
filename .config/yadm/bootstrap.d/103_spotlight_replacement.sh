SPOTLIGHT_SEARCH_HOTKEY=64

if [ "$system_type" = "Darwin" ]; then
  echo "${DIVIDER}\n[YADM] Spotlight replacement (Raycast)"
  if confirm "Replace Spotlight with Raycast?"; then
    brew install --cask raycast || note_failure "Raycast install failed"

    defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$SPOTLIGHT_SEARCH_HOTKEY" \
      "<dict><key>enabled</key><integer>0</integer></dict>" \
      || note_failure "could not disable the Spotlight Cmd+Space shortcut"
    /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

    sudo mdutil -a -i off || note_failure "mdutil failed to disable Spotlight indexing"

    echo "[YADM] Raycast stores its hotkey encrypted: set Cmd+Space as the Raycast hotkey in Raycast's settings"
    echo "[YADM] If Cmd+Space still opens Spotlight, log out and back in"
  fi
fi
