#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
APP="$HOME/.config/herdr-app"
TUI="$HOME/.config/herdr"
LAYOUT=shepherd
mkdir -p herdr herdr-app/layouts herdr-app/themes
cp "$TUI/config.toml" herdr/
cp "$APP/settings.json" "$APP/keys.json" herdr-app/
find herdr-app/layouts -type f -delete
cp "$APP/layouts/$LAYOUT.json" herdr-app/layouts/
for preview in "$APP/layouts/$LAYOUT".{svg,png}; do
  [ -f "$preview" ] && cp "$preview" herdr-app/layouts/
done
rsync -a --delete "$APP/themes/" herdr-app/themes/
[ -f "$APP/.posthog-herdr-enabled" ] && cp "$APP/.posthog-herdr-enabled" pieces.txt
