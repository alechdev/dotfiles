#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# .zshrc
ln -snf "$DOTFILES/zshrc" "$HOME/.zshrc"

# Hyprland
mkdir -p "$HOME/.config"
ln -snf "$DOTFILES/hypr" "$HOME/.config/hypr"

# Waybar
ln -snf "$DOTFILES/waybar" "$HOME/.config/waybar"

# Ghostty
ln -snf "$DOTFILES/ghostty" "$HOME/.config/ghostty"

# WezTerm
ln -snf "$DOTFILES/wezterm.lua" "$HOME/.wezterm.lua"
mkdir -p "$HOME/.config/wezterm"
ln -snf "$DOTFILES/wezterm" "$HOME/.config/wezterm/fonts"

echo "done"
