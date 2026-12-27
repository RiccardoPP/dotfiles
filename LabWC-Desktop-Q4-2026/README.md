# Alpine Linux Dotfiles (Labwc)

**Riccardo Palombo** — `email at riccardo dot im`

**Video:** — https://youtu.be/umNyfMMJZko

> Minimalist Wayland rice built on **Alpine Linux** and **Labwc**, optimized for a **2560×1440 (2K)** display with a retro UNIX/OS-inspired indigo & warm terracotta palette.

---

## Stack & Software

* **Compositor:** Labwc (`RP` custom theme)
* **Bar & Launcher:** Waybar, Fuzzel
* **Terminal & Shell:** Foot, Fish Shell
* **Editor & Browser:** Gram (Zed Editor Fork), Firefox
* **File Manager & Desktop:** PCManFM-Qt (desktop icons)
* **Notifications & Look:** Mako, nwg-look, qt6ct
* **Power Management:** TLP, `tlp-pd` (`power-profiles-daemon`)

## UI & Typography

* **Fonts:** CozetteVector, DotMatrix (https://github.com/Gissio/font_DotMatrix)
* **Icons:** Haiku Icons
* **Cursors:** Adwaita
* **Wallpaper:** Custom 4K, derived from https://wallhaven.cc/user/galriga/uploads

---

## Quick Setup

### 1. Install packages (Alpine Linux)
Reinstall all explicitly selected packages from the included `apk-world.txt` list:
```sh
doas apk add \$(cat apk-world.txt)
```

### 2. Copy dotfiles
```sh
cp -r home/. /home/$USER
```

### 3. Fix script permissions
```sh
chmod +x ~/.config/scripts/*
```

---

Happy ricing!
