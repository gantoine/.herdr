#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
APP="$HOME/.config/herdr-app"
TUI="$HOME/.config/herdr"
mkdir -p herdr herdr-app/layouts herdr-app/themes
cp "$TUI/config.toml" herdr/
cp "$APP/settings.json" "$APP/keys.json" herdr-app/
rsync -a --delete --exclude '.state' "$APP/layouts/" herdr-app/layouts/
rsync -a --delete "$APP/themes/" herdr-app/themes/
[ -f "$APP/.posthog-herdr-enabled" ] && cp "$APP/.posthog-herdr-enabled" pieces.txt
