#!/bin/bash

# Install Oh My Zsh (Standard check)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install the autosuggestions plugin
PLUGIN_PATH=${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
if [ ! -d "$PLUGIN_PATH" ]; then
    echo "Cloning zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions $PLUGIN_PATH
fi

# Handle conflicts
# Stow will fail if .zshrc already exists and isn't a symlink. 
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    echo "Backing up existing .zshrc..."
    mv ~/.zshrc ~/.zshrc.backup
fi

# 5. Stow Stow
echo "Installing Stow..."
sudo apt update && sudo apt install stow -y

echo "Stowing dotfiles..."
cd ~/dotfiles
stow zsh

echo "Setup complete! Restart your terminal."