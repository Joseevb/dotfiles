# Config files and setup scripts

This directory contains configuration files and setup scripts for various
applications.

## Requirements:

- Zsh
- Oh-My-Zsh
- Git
- Oh-My-Posh
- GNU Stow

## Setup

1. Install Requirements
2. Create `bin` directory -> `mkdir -p ~/.local/bin`
3. Clone this repo with its submodules: `git clone --recurse-submodules https://github.com/Joseevb/dotfiles.git`
4. For an existing clone, run `git submodule update --init --recursive`
5. Remove `~/.zshrc`
6. Execute `stow zsh`
7. `source ~/.zshrc`
8. Execute `setup_arch.sh` to install configuration for Arch Linux
