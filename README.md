# MangoWM Config

Dotfiles for MangoWM, Waybar, Foot, Fuzzel, and Fnott.

![Screenshot](showcase/images/1.png)

## Project Structure

```
mango/
├── config.toml             # MangoWM main configuration
├── cfg/
│   ├── anim.toml           # Animation
│   ├── bind.toml           # Key bindings
│   ├── clrz.toml           # Theme file
│   ├── input.toml          # Input handling
│   ├── layout.toml         # Layout definitions
│   ├── main.toml           # Main config entry point
│   ├── monitor.toml        # Monitor settings
│   ├── rules.toml          # Rule-based behavior
│   └── start.toml          # Startup options
├── scripts/
│   └── screenshot.sh       # Screenshot helper script
waybar/
├── config.jsonc            # Waybar configuration
├── clrz.css                # Theme for Waybar
├── style.css               # Waybar stylesheet
├── scripts/
│   └── toggle.sh           # Waybar toggle script
├── modules/
│   ├── audio.jsonc         # Audio controls
│   ├── backlight.jsonc     # Backlight control
│   ├── bluetooth.jsonc     # Bluetooth status
│   ├── mango.jsonc         # MangoWM integration module
│   ├── network.jsonc       # Network status
│   ├── power.jsonc         # Power management
│   ├── time.jsonc          # Clock display
│   ├── system.jsonc        # CPU/RAM/disk module (not used)
│   └── tray.jsonc          # Tray icon (not used)
fnott/
│   └── fnott.ini           # Fnott (notification) configuration
foot/
│   ├── foot.ini            # Foot terminal configuration
│   └── clrz.ini            # theme file for foot
fuzzel/
│   ├── fuzzel.ini          # Fuzzel configuration
│   ├── clrz.ini            # Theme file for fuzzel
│   ├── mango.sh            # Mango window switcher (SUPER+W)
│   └── powermenu.sh        # Lock/Logout/Reboot/Shutdown (SUPER+Q)
```

## What's Included

The repo bundles configs for five tools.
MangoWM is the tiling window manager. Its settings live in `mango/cfg/` and use TOML files.
Waybar handles the status bar. You'll find the main config, CSS styles, and individual module definitions inside `waybar/`.
Foot is the terminal emulator. Both its base config and the theme file sit in `foot/`.
Fuzzel is a launcher like dmenu or rofi. Both config and theme files along with a couple of scripts are in `fuzzel/`
Fnott is a notification app like dunst/mako. Config file is in `fnott/`.
Wallpapers can be found in the wallpapers folder. Used in the screenshots is `wallpapers/nature/mojave_minimal.png`

## Dependencies

The core tools these configs are for:

- `mangowm` — the window manager itself
- `waybar`, `foot`, `fuzzel`, `fnott`

Runtime tools used by the scripts and keybindings (without them some shortcuts and scripts will fail):

- `grim`, `slurp` — screenshots (`mango/scripts/screenshot.sh`)
- `ffmpeg`, `jq` — region crop and JSON parsing in screenshot.sh
- `notify-send` (libnotify) — screenshot notification (delivered by fnott)
- `mmsg` — MangoWM message helper, used by keybindings and scripts
- `swaylock`, `swayidle` — locking and idle handling (`SUPER+L`, startup exec list)
- `waypaper` — wallpaper restore on startup
- `playerctl`, `wpctl`, `brightnessctl` — media, volume, and brightness keys
- `polkit-gnome` — authentication agent started on login

## Usage

Copy the files into your XDG directories:

- `mango/` → `~/.config/mango/`
- `waybar/` → `~/.config/waybar/`
- `foot/` → `~/.config/foot/`
- `fuzzel/` → `~/.config/fuzzel/`
- `fnott/` → `~/.config/fnott/`
  Restart each program to apply the changes.

## License

MIT
