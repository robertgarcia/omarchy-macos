#!/bin/bash
# Capa 5: starts the macOS-style dock once. Called at login by the macos theme
# (themes/macos/hyprland.lua) and by the theme-set hook when switching to it.
# A second nwg-dock-hyprland would toggle the first one's visibility, so guard.
pgrep -f '^nwg-dock-hyprland' >/dev/null && exit 0
# First run: seed the pinned apps. After that the dock owns the file (right-click > pin/unpin).
pins="${XDG_CACHE_HOME:-$HOME/.cache}/nwg-dock-pinned"
[[ -e $pins ]] || cp "$(dirname "$(realpath "$0")")/pinned" "$pins"
# Omarchy 4.6 replaced Nautilus with Folio as its file manager, and an update
# uninstalls Nautilus. Pin whichever of the two is installed, so the Finder
# button keeps opening something.
has_app() { [[ -f ${XDG_DATA_HOME:-$HOME/.local/share}/applications/$1.desktop || -f /usr/share/applications/$1.desktop ]]; }
if has_app folio && ! has_app org.gnome.Nautilus; then
  sed -i 's/^org\.gnome\.Nautilus$/folio/' "$pins"
elif has_app org.gnome.Nautilus && ! has_app folio; then
  sed -i 's/^folio$/org.gnome.Nautilus/' "$pins"
fi
# Always visible, like macOS by default; -x makes windows stop above it.
# (-d autohide only reacts to a narrow strip at the bottom centre, too easy to miss.)
# The launcher button opens Omarchy's app grid, the Launchpad equivalent.
# On the external monitor when there is one (any output that is not the laptop's
# eDP panel); otherwise nwg-dock picks the focused one.
# shortcut: chosen at start, so a monitor plugged in later needs a dock restart.
external=$(hyprctl monitors -j | jq -r '[.[] | select(.name | startswith("eDP") | not)][0].name // empty')
exec nwg-dock-hyprland -x -i 28 -mb 5 -lp start ${external:+-o "$external"} -c "omarchy-shell omarchy.dock apps"
