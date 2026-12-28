#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
app="$(find "$here" -maxdepth 1 -name 'SaphirMod-*.AppImage' | sort -V | tail -1)"
[ -n "$app" ] || { echo "Keine SaphirMod-AppImage neben install.sh gefunden."; exit 1; }
default="$HOME/.local/opt/SaphirMod"
read -rp "Installationsordner [$default]: " dir || true
dir="${dir:-$default}"
dir="${dir/#\~/$HOME}"
mkdir -p "$dir"
dir="$(cd "$dir" && pwd)"
cp "$app" "$dir/SaphirMod.AppImage"
chmod +x "$dir/SaphirMod.AppImage"
mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/saphirmod.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=SaphirMod
Exec="$dir/SaphirMod.AppImage"
Categories=Game;
Terminal=false
DESKTOP
echo "Installiert in $dir"
