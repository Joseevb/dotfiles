#!/bin/bash

# Function to prompt for confirmation
confirm() {
    read -rp "$1 (y/n): " choice
    case "$choice" in
        y|Y ) return 0 ;;
        n|N ) return 1 ;;
        * ) echo "Invalid input, defaulting to no"; return 1 ;;
    esac
}

# Function to update and install required packages
install_packages() {
    echo "Updating package lists..."
    sudo apt update
    sudo apt install -y git zsh fd-find openjdk-17-jdk fuse bat
}

# Function to install Neovim
install_neovim() {
    echo "Downloading the latest Neovim AppImage to the cache directory..."
    curl -Lo ./nvim.appimage https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
    chmod u+x ./nvim.appimage
    echo "Linking Neovim AppImage to /usr/local/bin..."
    sudo ln -sf "$PWD/nvim.appimage" /usr/local/bin/nvim

    if nvim --version &>/dev/null; then
        echo "Neovim installed successfully and is accessible with the 'nvim' command."
    else
        echo "Failed to install Neovim."
        exit 1
    fi
}

# Function to install mise
install_mise() {
    if ! command -v mise &> /dev/null; then
        echo "Installing mise..."
        curl https://mise.run | sh
    else
        echo "mise is already installed."
    fi
}

# Function to install fzf
install_fzf() {
    if ! command -v fzf &> /dev/null; then
        git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
        ~/.fzf/install
        link_fd   # Automatically link fd for fzf after installing fzf
    else
        echo "fzf is already installed."
    fi
}

# Function to install tmux
install_tmux() {
    if ! command -v tmux &> /dev/null; then
        sudo apt purge tmux
        sudo apt install libevent-dev libncurses5-dev libncursesw5-dev bison byacc -y
        curl -s https://api.github.com/repos/tmux/tmux/releases/latest | grep "browser_download_url" | grep "tar.gz" | cut -d '"' -f 4 | xargs curl -LO
        tar -zxf tmux-*.tar.gz
        cd tmux-*/
        ./configure
        make && sudo make install
    else
        echo "tmux is already installed."
    fi
}

# Function to install uv
install_uv() {
    if ! command -v uv &> /dev/null; then
        echo "Installing uv..."
        curl -LsSf https://astral.sh/uv/install.sh | sh
    else
        echo "uv is already installed."
    fi
}

# Function to link fd for fzf (called after fzf installation)
link_fd() {
    if ! command -v fd &> /dev/null; then
        ln -s $(which fdfind) ~/.local/bin/fd
    fi
}

# Function to ensure bat is linked correctly 
link_bat() {
    if ! command -v bat &> /dev/null; then
        mkdir -p ~/.local/bin
        ln -s /usr/bin/batcat ~/.local/bin/bat
    fi
}

# Function to install plugins for zsh
install_zsh_plugins() {
    ZSH_CUSTOM=${ZSH_CUSTOM:-~/.oh-my-zsh/custom}
    mkdir -p "$ZSH_CUSTOM/plugins"

    declare -A plugins=( 
        ["zsh-autosuggestions"]="https://github.com/zsh-users/zsh-autosuggestions"
        ["zsh-syntax-highlighting"]="https://github.com/zsh-users/zsh-syntax-highlighting.git"
        ["autoswitch_virtualenv"]="https://github.com/MichaelAquilina/zsh-autoswitch-virtualenv.git"
        ["you-should-use"]="https://github.com/MichaelAquilina/zsh-you-should-use.git"
        ["zsh-bat"]="https://github.com/fdellwing/zsh-bat.git"
    )

    for plugin in "${!plugins[@]}"; do
        if [ ! -d "$ZSH_CUSTOM/plugins/$plugin" ]; then
            echo "Cloning $plugin..."
            git clone "${plugins[$plugin]}" "$ZSH_CUSTOM/plugins/$plugin"
        fi
    done
}

# Function to install Yazi
install_yazi() {
    if ! command -v yazi &> /dev/null; then
        echo "Yazi not found. Installing from source..."
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
        rustup update
        cargo install --locked yazi-fm yazi-cli
    else
        echo "Yazi is already installed."
    fi
}

# Function to stow configuration files
stow_configs() {
    echo "Stowing configuration files..."
    stow -v -d ~/dotfiles -t ~ zsh tmux nvim git live-server bat yazi prettierd sway waybar
}

# Main setup steps
echo "Creating cache directory..."
mkdir -p cache
cd cache

echo "Welcome to the work environment setup script!"
confirm "Install required packages?" && install_packages
confirm "Install Neovim?" && install_neovim
confirm "Install mise?" && install_mise
confirm "Install fzf?" && install_fzf
confirm "Install tmux?" && install_tmux
confirm "Install uv?" && install_uv
confirm "Link bat?" && link_bat
confirm "Install zsh plugins?" && install_zsh_plugins
confirm "Install Yazi?" && install_yazi

# Stow mandatory configs
echo "Stowing configuration files..."
stow_configs

# Cleanup
echo "Cleaning up..."
cd ..
rm -rf cache

echo "Setup complete. Please restart your terminal."
