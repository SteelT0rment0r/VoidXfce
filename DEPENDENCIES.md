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

## 5. Theme / icons / cursors / font (the look)

| Item | Void package | Notes |
|------|-------------|-------|
| GTK theme | `adw-gtk3` | **VUR / community** — not in main repo. See below. |
| Icon theme | `papirus-icon-theme` | main repo |
| Cursor theme | `bibata-cursor-theme` | **VUR / source** — may need VUR |
| Font | `maple-mono-nf` / `maplemono-nf-font` | **VUR / source** — may need VUR |

If a package is missing from main repos, add the Void User Repository:

```sh
echo 'repository=https://repo.osowoso.org/x86_64' | sudo tee /etc/xbps.d/00-VUR.conf
sudo xbps-install -S
```

Then install the missing pieces:

```sh
sudo xbps-install -S adw-gtk3 bibata-cursor-theme maple-mono-nf-font
```

If still unavailable, build from source:
- adw-gtk3: https://github.com/lassekongo83/adw-gtk3 → `~/.themes`
- Bibata cursors: https://github.com/ful1e5/Bibata_Cursor → `~/.icons`
- Maple Mono NF: https://github.com/madmaliks/mononoki ... actually Maple Mono: https://github.com/subframe7536/Maple-font → `~/.local/share/fonts`

After installing fonts, run:

```sh
fc-cache -fv
```

## 6. Optional but used by this config

```sh
sudo xbps-install -S eza        # fish `ls`/`ll` aliases use eza
sudo xbps-install -S nvim       # $EDITOR / $VISUAL in config.fish
sudo xbps-install -S librewolf  # browser (Super + b on NixOS; rebind as you like)
```

## Full one-liner (main repo only)

```sh
sudo xbps-install -S xorg xfce4 xfce4-notifyd xfce4-power-manager \
  xfce4-screensaver xfce4-taskmanager xfce4-whiskermenu-plugin \
  xfce4-clipman-plugin xfce4-pulseaudio-plugin xfce4-screenshooter \
  thunar-volman lightdm lightdm-gtk3-greeter elogind fish eza nvim \
  papirus-icon-theme
```

Then handle theme/font/cursor via VUR or source (step 5).

## Apply the config

```sh
git clone <your-repo-url> ~/xfce-desktop-repo
cd ~/xfce-desktop-repo
./install.sh
```

Then reboot and choose the **Xfce** session at LightDM.
