#!/bin/sh
# Installs tower into ~/.local/bin and adds it to the apps menu.
set -eu
cd "$(dirname "$0")"
if [ ! -x tower ]; then
  command -v blood >/dev/null || { echo "Building tower needs Blood: https://github.com/anomalyco/blood#get-started" >&2; exit 1; }
  blood build -o tower
fi
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/scalable/apps"
install -m 755 tower "$HOME/.local/bin/tower"
install -m 644 icon.svg "$HOME/.local/share/icons/hicolor/scalable/apps/tower-radar.svg"
cat > "$HOME/.local/share/applications/tower-radar.desktop" <<D
[Desktop Entry]
Type=Application
Name=Tower
Comment=See and stop what is running on this computer
Exec="$HOME/.local/bin/tower"
Icon=tower-radar
Categories=Development;System;
D
echo "Installed. Open Tower from your apps menu, or run: tower"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "To use the command, add this to your shell profile: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
