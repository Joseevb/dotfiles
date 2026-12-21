# Current CachyOS profile

From any directory run `~/dotfiles/__setup/auto_stow.sh --dry-run` and then
`~/dotfiles/__setup/auto_stow.sh`. Initialize Git submodules first.
The profile leaves Waybar, Zsh, old Hyprland files and Fish state alone.

To enable hourly snapshots after Stow on a new machine, run

```sh
systemctl --user daemon-reload
systemctl --user enable --now app-inventory.timer
systemctl --user start app-inventory.service
```

Open installed.tsv or run `column -ts "$(printf '\t')" ~/dotfiles/__setup/inventory/installed.tsv | less -S`.
The service runs locally with Python 3 and pacman. It uses the first matching
repository in local sync database order, then Paru's cached AUR names for
foreign packages. These are possible update sources, not installation history.
Flatpak entries include origin and scope. AppImages directly in ~/Applications
are detected by filename or header. Other standalone binaries, language
packages and game libraries are outside this inventory.
The timer never upgrades, stages, commits or pushes anything.
