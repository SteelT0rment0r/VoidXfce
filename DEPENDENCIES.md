# Void Linux dependencies

Package names below are for **Void Linux (glibc)**, `xbps` package manager.  
Verify exact names with `xbps-query -Rs <name>` before installing — a few
items (theme, cursor, font) live in the Void User Repository (VUR) or must be
built from source.

## 1. Base system & X server

```sh
sudo xbps-install -S xorg xfce4
```

`xfce4` is the meta-package and pulls in:
`xfce4-panel`, `xfce4-session`, `xfwm4`, `Thunar`, `Mousepad`, `Ristretto`,
`xfce4-terminal`, `xfce4-settings`, `xfconf`, `libxfce4ui`, `libxfce4util`,
`xfdesktop`, `xfce4-appfinder`.

## 2. Extra XFCE plugins & utilities (matching this config)

```sh
sudo xbps-install -S \
  xfce4-notifyd \
  xfce4-power-manager \
  xfce4-screensaver \
  xfce4-taskmanager \
  xfce4-whiskermenu-plugin \
  xfce4-clipman-plugin \
  xfce4-pulseaudio-plugin \
  xfce4-screenshooter \
  thunar-volman
```

## 3. Display manager (LightDM)

XFCE on Void does not include a login manager by default.

```sh
sudo xbps-install -S lightdm lightdm-gtk3-greeter elogind
sudo ln -s /etc/sv/elogind /var/service/
sudo ln -s /etc/sv/lightdm /var/service/
```

Alternatively use GDM (`gdm`) if you prefer, but LightDM + GTK3 greeter is the
lightest option and works well with XFCE.

## 4. Shell

```sh
sudo xbps-install -S fish
```

`fish` is the login shell used by `xfce4-terminal` via `Super + Return`.
Set it as your login shell:

```sh
chsh -s /usr/bin/fish   # or: sudo usermod -s /usr/bin/fish $USER
```

## 5. CLI / TUI utilities (your desktop apps)

All of these are in the official Void repos:

```sh
sudo xbps-install -S \
  btop       # system monitor (config in ~/.config/btop)
  cava       # audio visualizer (config in ~/.config/cava)
  fastfetch  # system info (config in ~/.config/fastfetch) \
  eza        # modern ls replacement (fish `ls`/`ll` aliases use it) \
  neovim     # $EDITOR / $VISUAL (config in ~/.config/nvim) \
  htop       # system monitor (config in ~/.config/htop) \
  ghostty    # GPU-accelerated terminal (config in ~/.config/ghostty) \
  foot       # Wayland-native terminal (config in ~/.config/foot) \
  kitty      # GPU-accelerated terminal (config in ~/.config/kitty) \
  librewolf  # privacy-focused browser (config in ~/.config/librewolf)
```

## 6. Theme / icons / cursors / font (the look)

| Item | Void package | Notes |
|------|-------------|-------|
| GTK theme | `adw-gtk3` | **VUR / community** — not in main repo. See below. |
| XFCE WM theme | `PitchBlack` | **Custom theme** — shipped in this repo under `themes/PitchBlack/`. Copy to `~/.themes/`. |
| Icon theme | `papirus-icon-theme` | main repo |
| Cursor theme | `Adwaita` | `adwaita-icon-theme` (main repo) — confirmed correct, no change needed. |
| Font | `maple-mono-nf` / `maplemono-nf-font` | **VUR / source** — may need VUR |

Cursor theme `Adwaita` is what `xsettings.xml` records and is correct as-is.

If a package is missing from main repos, add the Void User Repository:

```sh
echo 'repository=https://repo.osowoso.org/x86_64' | sudo tee /etc/xbps.d/00-VUR.conf
sudo xbps-install -S
```

Then install the missing pieces:

```sh
sudo xbps-install -S adw-gtk3 maple-mono-nf-font
```

If still unavailable, build from source:
- adw-gtk3: https://github.com/lassekongo83/adw-gtk3 → `~/.themes`
- Maple Mono NF: https://github.com/subframe7536/Maple-font → `~/.local/share/fonts`

After installing fonts, run:

```sh
fc-cache -fv
```

## 7. Full one-liner (main repo only)

```sh
sudo xbps-install -S xorg xfce4 xfce4-notifyd xfce4-power-manager \
  xfce4-screensaver xfce4-taskmanager xfce4-whiskermenu-plugin \
  xfce4-clipman-plugin xfce4-pulseaudio-plugin xfce4-screenshooter \
  thunar-volman lightdm lightdm-gtk3-greeter elogind fish eza neovim htop \
  btop cava fastfetch ghostty foot kitty librewolf \
  papirus-icon-theme adwaita-icon-theme
```

Then handle GTK theme/font via VUR or source (step 6), and copy the PitchBlack
WM theme via `./install.sh`.

## Apply the config

```sh
git clone <your-repo-url> ~/xfce-desktop-repo
cd ~/xfce-desktop-repo
./install.sh
```

Then reboot and choose the **Xfce** session at LightDM.
