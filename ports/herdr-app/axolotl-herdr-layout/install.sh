#!/usr/bin/env bash
# Spielt das Layout "axolotl-herdr-layout" und seine Mods in ~/.config/herdr-app ein.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
mkdir -p "$DEST/layouts" "$DEST/mods"
cp "$HERE/layouts/axolotl-herdr-layout.json" "$DEST/layouts/"
cp -R "$HERE/mods/." "$DEST/mods/"
echo "Installiert nach $DEST. Layout wechseln: herdr-app do layout.switch '{\"name\":\"axolotl-herdr-layout\"}'"
