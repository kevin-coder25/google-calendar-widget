#!/usr/bin/env bash
# Installs the Google Calendar & Reminder Widget for the current user.
set -euo pipefail

uuid="google-calendar-widget@kevin.local"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target="${XDG_DATA_HOME:-$HOME/.local/share}/gnome-shell/extensions/$uuid"
settings="${XDG_CONFIG_HOME:-$HOME/.config}/google-calendar-widget/settings.ini"

mkdir -p "$target"
install -m 644 "$here/$uuid/metadata.json" "$here/$uuid/extension.js" "$target/"
install -m 755 "$here/$uuid/widget.py" "$target/"

# Keep settings the user already has.
if [[ ! -e "$settings" ]]; then
    install -D -m 644 "$here/config/google-calendar-widget/settings.ini" "$settings"
fi

echo "Installed to $target"
if gnome-extensions enable "$uuid" 2>/dev/null; then
    echo "Enabled. If you updated an existing install, log out and back in to load the new code."
else
    echo "Log out and back in, then run: gnome-extensions enable $uuid"
fi
