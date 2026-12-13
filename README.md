# XFCE Desktop Config (portable)

Keyboard-centric XFCE desktop configuration, originally built on NixOS and now packaged so it can be recreated on **Void Linux (glibc)** — or any distro running XFCE.

## What this gives you

- **XFCE on X11** with `xfwm4` as the window manager.
- **Dark theme:** `adw-gtk3` (GTK) / `adw-gtk3-dark` (XFCE `xsettings`), Papirus-Dark icons, Adwaita cursors.
- **Window manager theme:** `PitchBlack` (custom, shipped in `themes/PitchBlack/` — copy to `~/.themes/`).
- **Font:** Maple Mono NF (terminal, panel clock, window titles).
- **Wallpaper:** `wallpapers/train.jpg`.
- **Keyboard-driven workflow** (no point-and-click):
  - `Super + Return` → open `xfce4-terminal` (runs `fish`, your login shell)
  - `Super + 1..9` → switch to workspace 1..9
  - `Super + q` → close the focused window
  - `Super + Left/Right/Up/Down` → tile the focused window to that half of the screen
  - `Super + left-drag` → move a window
  - `Super + right-drag` → resize a window
- **Focus follows the mouse** (`click_to_focus = false`, `focus_delay = 0`); windows raise on click, not on hover.
- **Mouse move/resize modifier:** `Super` (`easy_click = Super`).

## Files

```
xfce-desktop-repo/
├── README.md               # this file
├── DEPENDENCIES.md         # Void Linux package list + install commands
├── install.sh              # copies configs into ~/.config and sets the wallpaper
├── xfce/xfconf/xfce-perchannel-xml/   # XFCE settings (xfconf channels)
│   ├── xfwm4.xml           # window manager: focus, tiling, easy_click, theme
│   ├── xfce4-keyboard-shortcuts.xml   # Super keybindings
│   ├── xsettings.xml       # GTK theme, icons, cursor, dark mode
│   ├── xfce4-desktop.xml   # desktop wallpaper (train.jpg)
│   ├── xfce4-panel.xml     # panel layout (whiskermenu, pager, clock, etc.)
│   ├── xfce4-terminal.xml  # terminal prefs
│   ├── xfce4-session.xml, xfce4-appfinder.xml, thunar.xml, keyboards.xml, displays.xml, xfce4-notifyd.xml
├── gtk/                    # GTK settings (read by GTK apps directly)
│   ├── gtk-3.0/settings.ini
│   ├── gtk-4.0/settings.ini
│   └── gtkrc-2.0
├── wallpapers/               # your wallpaper collection (27 images, train.jpg is active)
├── themes/                 # XFCE window manager themes
│   └── PitchBlack/         # custom dark WM theme (copy to ~/.themes/)
├── fish/                   # fish shell config (your login shell)
│   ├── config.fish
│   └── conf.d/
├── cli/                    # CLI / TUI app configs (btop, cava, fastfetch, htop, nvim, ghostty, foot, kitty)
│   ├── btop/
│   ├── cava/
│   ├── fastfetch/
│   ├── htop/
│   ├── nvim/
│   ├── ghostty/
│   ├── foot/
│   └── kitty/
└── fonts/                  # (empty) Maple Mono NF is not shipped here — see DEPENDENCIES.md
```

## Quick start on Void Linux

```sh
# 1. Install dependencies (see DEPENDENCIES.md for the full list)
sudo xbps-install -S xorg xfce4 lightdm lightdm-gtk3-greeter elogind fish

# 2. Enable services
sudo ln -s /etc/sv/elogind /var/service/
sudo ln -s /etc/sv/lightdm /var/service/

# 3. Clone this repo
git clone <your-repo-url> ~/xfce-desktop-repo
cd ~/xfce-desktop-repo

# 4. Apply configs
./install.sh

# 5. Reboot and log into the Xfce session at LightDM
sudo reboot
```

After rebooting, log in to **Xfce Session** at LightDM. Your keybindings, theme, focus behaviour, and wallpaper will be applied automatically via xfconf on first login.

## Notes

- xfconf writes your live changes back to `~/.config/xfce4/xfconf/xfce-perchannel-xml/`, so anything you tweak in the GUI is preserved locally.
- The `install.sh` script only **copies** files; it does not install packages. Run `DEPENDENCIES.md` first.
- If a theme/icon/cursor/font package is missing from the main Void repos, look in the **Void User Repository (VUR)** or install from source (see `DEPENDENCIES.md`).
