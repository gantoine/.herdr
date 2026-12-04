#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
APP="$HOME/.config/herdr-app"
TUI="$HOME/.config/herdr"
mkdir -p "$APP/layouts" "$APP/themes" "$TUI"
cp herdr/config.toml "$TUI/"
cp herdr-app/settings.json herdr-app/keys.json "$APP/"
rsync -a herdr-app/layouts/ "$APP/layouts/"
rsync -a herdr-app/themes/ "$APP/themes/"
