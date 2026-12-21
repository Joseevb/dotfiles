#!/bin/sh
set -eu
repo=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
# Keep optional and legacy packages out of the current desktop profile.
packages="autostart bat caelestia foot
inventory notification-icons kitty mimeapps.list mise nvidia nvim nvim-mini prettierd qt5ct qt6ct
scripts starship sway swaync tmux uwsm wofi xdg-desktop-portal xsettingsd yazi"
apply_profile() {
    stow -d "$repo" -t "$HOME" "$@" $packages
    # Link individual files so ignored state and legacy files stay out.
    stow -d "$repo" -t "$HOME" "$@" --no-folding btop fastfetch fish gtk-3.0 gtk-4.0 hypr
}
apply_profile -n
case "${1-}" in
    --dry-run|-n) exit 0 ;;
    '')
        apply_profile
        # Caelestia replaces these files on theme changes. Seed missing files only.
        defaults="$repo/__setup/theme-defaults"
        for source in "$defaults"/.config/*/* "$defaults"/.config/*/*/*; do
            [ -f "$source" ] || continue
            target="$HOME/${source#"$defaults"/}"
            if [ ! -e "$target" ] && [ ! -L "$target" ]; then
                mkdir -p "$(dirname "$target")"
                cp "$source" "$target"
            fi
        done
        ;;
    *) echo "Usage: $0 [--dry-run]" >&2; exit 2 ;;
esac
