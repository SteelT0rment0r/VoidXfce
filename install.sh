#!/usr/bin/env bash
#
# install.sh — Apply this XFCE desktop config to the current user.
#
# Usage:
#   ./install.sh
#
# Copies xfconf/GTK/fish configs into ~/.config and the wallpaper into
# ~/Pictures/wallpapers. It does NOT install packages — see DEPENDENCIES.md.
#
# Safe to re-run; existing files are overwritten.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONF_DIR="$HOME/.config/xfce4/xfconf/xfce-perchannel-xml"
GTK3_DIR="$HOME/.config/gtk-3.0"
GTK4_DIR="$HOME/.config/gtk-4.0"
WALLPAPER_DIR="$HOME/Pictures/wallpapers"
FISH_DIR="$HOME/.config/fish"
THEMES_DIR="$HOME/.themes"

echo "==> Creating target directories"
mkdir -p "$CONF_DIR" "$GTK3_DIR" "$GTK4_DIR" "$WALLPAPER_DIR" "$FISH_DIR/conf.d" "$THEMES_DIR"

echo "==> Copying xfconf settings"
cp "$REPO_DIR/xfce/xfconf/xfce-perchannel-xml"/*.xml "$CONF_DIR/"

echo "==> Copying GTK settings"
cp "$REPO_DIR/gtk/gtk-3.0/settings.ini" "$GTK3_DIR/settings.ini"
cp "$REPO_DIR/gtk/gtk-4.0/settings.ini" "$GTK4_DIR/settings.ini"
cp "$REPO_DIR/gtk/gtkrc-2.0" "$HOME/.gtkrc-2.0"

echo "==> Copying wallpaper"
cp "$REPO_DIR/wallpapers/train.jpg" "$WALLPAPER_DIR/train.jpg"

echo "==> Copying XFCE window manager theme (PitchBlack)"
cp -r "$REPO_DIR/themes/PitchBlack" "$THEMES_DIR/PitchBlack"

echo "==> Copying fish config"
cp "$REPO_DIR/fish/config.fish" "$FISH_DIR/config.fish"
cp "$REPO_DIR/fish/conf.d"/*.fish "$FISH_DIR/conf.d/" 2>/dev/null || true

echo "==> Copying CLI / TUI app configs"
for app in btop cava fastfetch htop nvim ghostty foot kitty; do
  if [ -d "$REPO_DIR/cli/$app" ]; then
    mkdir -p "$HOME/.config/$app"
    cp -r "$REPO_DIR/cli/$app"/. "$HOME/.config/$app/" 2>/dev/null || true
  fi
done

echo "==> Applying live xfconf values (no-op if XFCE is not running)"
if command -v xfconf-query >/dev/null 2>&1; then
  # Window manager behaviour
  xfconf-query -c xfwm4 -p /general/click_to_focus -s false 2>/dev/null || true
  xfconf-query -c xfwm4 -p /general/focus_delay -s 0 2>/dev/null || true
  xfconf-query -c xfwm4 -p /general/raise_on_focus -s false 2>/dev/null || true
  xfconf-query -c xfwm4 -p /general/raise_on_click -s true 2>/dev/null || true
  xfconf-query -c xfwm4 -p /general/easy_click -s Super 2>/dev/null || true

  # Theme
  xfconf-query -c xsettings -p /Net/ThemeName -s adw-gtk3-dark 2>/dev/null || true

  # Keybindings
  xfconf-query -c xfce4-keyboard-shortcuts -p '/commands/custom/<Super>Return' -s 'xfce4-terminal' 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p '/xfwm4/custom/<Super>q' -n -t string -s 'close_window_key' 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p '/xfwm4/custom/<Super>Left' -n -t string -s 'tile_left_key' 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p '/xfwm4/custom/<Super>Right' -n -t string -s 'tile_right_key' 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p '/xfwm4/custom/<Super>Up' -n -t string -s 'tile_up_key' 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p '/xfwm4/custom/<Super>Down' -n -t string -s 'tile_down_key' 2>/dev/null || true
  for i in 1 2 3 4 5 6 7 8 9; do
    xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Super>$i" -n -t string -s "workspace_${i}_key" 2>/dev/null || true
  done
fi

echo
echo "==> Done."
echo "    Log out and back into the Xfce session for all settings to take effect."
echo "    Keybindings: Super+Return terminal, Super+1..9 workspaces, Super+q close,"
echo "    Super+arrows tile, Super+drag move/resize, focus follows mouse."
