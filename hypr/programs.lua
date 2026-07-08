
-- PROGRAMS
terminal = "alacritty"
fileManager = "nautilus -w"
fileManagerAdmin = "nautilus admin:/// -w"
menu = "wofi --show drun"
discord = "vesktop --ozone-platform=wayland --enable-blink-features=MiddleClickAutoscroll"
polkit = "/usr/libexec/hyprpolkitagent"
player = "rhythmbox"
powerMenu = "eww open power"

-- PATHS
HYPRSHOT_DIR = "~/Pictures/screenshots"

-- Screen Shots
local ss = "~/.local/bin/hyprshot"
ssRegion = ss .. " -z -m region --clipboard-only"
ssRegionSave = ss .. " -z -m region -o " .. HYPRSHOT_DIR
ssScreen = ss .." -m output -m active --clipboard-only"
ssScreenSave = ss .. " -m output -m active -o " .. HYPRSHOT_DIR
ssWindow = ss .. " -m window --clipboard-only"
