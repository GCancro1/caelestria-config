#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Deploying caelestia configs..."

# Symlink caelestia config
if [ -L "$HOME/.config/caelestia" ]; then
    rm "$HOME/.config/caelestia"
elif [ -d "$HOME/.config/caelestia" ]; then
    echo "Warning: ~/.config/caelestia is a real directory, backing up..."
    mv "$HOME/.config/caelestia" "$HOME/.config/caelestia.bak.$(date +%s)"
fi
ln -sf "$SCRIPT_DIR/.config/caelestia" "$HOME/.config/caelestia"
echo "  ~/.config/caelestia -> $SCRIPT_DIR/.config/caelestia"

# Symlink nwg-displays config
if [ -L "$HOME/.config/nwg-displays" ]; then
    rm "$HOME/.config/nwg-displays"
elif [ -d "$HOME/.config/nwg-displays" ]; then
    echo "Warning: ~/.config/nwg-displays is a real directory, backing up..."
    mv "$HOME/.config/nwg-displays" "$HOME/.config/nwg-displays.bak.$(date +%s)"
fi
ln -sf "$SCRIPT_DIR/.config/nwg-displays" "$HOME/.config/nwg-displays"
echo "  ~/.config/nwg-displays -> $SCRIPT_DIR/.config/nwg-displays"

echo "Done."
