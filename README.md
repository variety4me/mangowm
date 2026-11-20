# MangoWM Config

Dotfiles for MangoWM, Waybar, and Kitty.

![Screenshot](assets/screenshot.png)

## Project Structure

```
mango/
├── config.toml              # MangoWM main configuration
├── cfg/
│   ├── anim.toml           # Animation settings
│   ├── layout.toml         # Layout definitions
│   ├── rules.toml          # Rule-based behavior
│   ├── clrz.toml           # Clrz (clipboard) configuration
│   ├── input.conf          # Input handling
│   ├── bind.toml           # Key bindings
│   ├── start.toml          # Startup options
│   ├── monitor.toml        # Monitor settings
│   └── main.toml           # Main config entry point
├── scripts/
│   └── screenshot.sh       # Screenshot helper script
waybar/
├── config.jsonc            # Waybar configuration
├── style.css               # Waybar stylesheet
├── scripts/
│   └── toggle.sh           # Waybar toggle script
├── modules/
│   ├── launcher.jsonc     # Launcher module
│   ├── niri.jsonc         # Niri (notifications) module
│   ├── mango.jsonc        # MangoWM integration module
│   ├── backlight.jsonc    # Backlight control
│   ├── battery.jsonc      # Battery status
│   ├── tray.jsonc         # Tray icon
│   ├── power.jsonc        # Power management
│   ├── bluetooth.jsonc    # Bluetooth status
│   ├── audio.jsonc        # Audio controls
│   ├── time.jsonc         # Clock display
│   └── network.jsonc      # Network status
kitty/
├── kitty.conf              # Kitty terminal configuration
└── clrz.conf               # Clrz (clipboard) integration for Kitty
```

## What's Included

The repo bundles configs for three tools.
MangoWM is the tiling window manager. Its settings live in `mango/cfg/` and use TOML files.
Waybar handles the status bar. You'll find the main config, CSS styles, and individual module definitions inside `waybar/`.
Kitty is the terminal emulator. Both its base config and the clipboard integration sit in `kitty/`.
Wallpaper can be found in the assets folder `pune-university-kanagawa-3840x2160.png`

## Usage

Copy the files into your XDG directories:

- `mango/` → `~/.config/mangowm/`
- `waybar/` → `~/.config/waybar/`
- `kitty/` → `~/.config/kitty/`
  Restart each program to apply the changes.

## License

MIT
