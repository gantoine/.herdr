#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
DOTFILES="$PWD"
APP="$HOME/.config/herdr-app"
TUI="$HOME/.config/herdr"
POSTHOG_HERDR="${POSTHOG_HERDR:-$HOME/workspace/herdr}"

[ -d "$POSTHOG_HERDR/.git" ] || git clone https://github.com/PostHog/herdr.git "$POSTHOG_HERDR"
while read -r piece; do
  [ -n "$piece" ] && "$POSTHOG_HERDR/install.sh" enable "$piece"
done < "$DOTFILES/pieces.txt"

mkdir -p "$APP/layouts" "$TUI"
cp "$DOTFILES/herdr/config.toml" "$TUI/"
cp "$DOTFILES/herdr-app/settings.json" "$DOTFILES/herdr-app/keys.json" "$APP/"
rsync -a "$DOTFILES/herdr-app/layouts/" "$APP/layouts/"

if command -v herdr-app >/dev/null; then
  herdr-app do layout.switch '{"name":"shepherd"}' >/dev/null || true
fi
