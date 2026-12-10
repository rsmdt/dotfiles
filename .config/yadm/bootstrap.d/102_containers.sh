echo "${DIVIDER}\n[YADM] Containers (OrbStack or Docker Desktop)"
read -p "[YADM] Which container runtime do you wish to install? [N/orbstack/docker] " containerRuntime
case $containerRuntime in
  [Oo]* )
    brew install --cask orbstack || note_failure "OrbStack install failed"
    ;;
  [Dd]* )
    brew install --cask docker-desktop || note_failure "Docker Desktop install failed"
    ;;
  * ) echo "Skipping...";;
esac
