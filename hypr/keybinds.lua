-- KEYBINDS
local mainMod = "SUPER"
local windowInfo = 'hyprctl activewindow | grep initialClass | sed "s/^\t/\"/;s/:/\"/" | xargs notify-send'

-- BINDS
hl.bind(mainMod .. " + C", hl.dsp.window.close())
--hl.bind(mainMod .. " + Q", hl.notify("a12"))
hl.bind(mainMod .. " + CTRL + C", hl.dsp.window.kill())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManagerAdmin))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({mode="maximized", action="toggle"}))
--hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({mode="fullscreen", action="toggle"}))
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen({mode="fullscreen", action="toggle"}))
hl.bind(mainMod .. " + I", hl.dsp.exec_raw(windowInfo))
hl.bind(mainMod .. " + CTRL + I", hl.dsp.exec_cmd('hyprland-dialog --title "Window Info"  --text "$(hyprctl activewindow)"'))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.layout("swapsplit"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(powerMenu))
--hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd(screenSleep))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprshutdown"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exit())
hl.bind("SHIFT + CTRL + M", hl.dsp.pass({window="class:vesktop"}))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.float({ action = "on" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd("hyprctl switchxkblayout current next"))
hl.bind(mainMod .. " + CTRL + EQUAL", hl.dsp.exec_cmd("hyprpicker -a"))

-- Screenshots
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ssRegion))
hl.bind(mainMod .. " + SHIFT + CTRL + S", hl.dsp.exec_cmd(ssRegionSave))
hl.bind(mainMod .. " + SHIFT + ALT + S", hl.dsp.exec_cmd(ssWindow))
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd(ssScreenSave))
hl.bind("PRINT", hl.dsp.exec_cmd(ssScreen))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Swap windows
hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.swap({ direction = "down" }))

-- Switch workspaces
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i}))
end
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + SHIFT + right",   hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.focus({ workspace = "e+1" }))

-- Move active window to a workspace
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + SHIFT + CTRL + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + SHIFT + CTRL + left",  hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + CTRL + up",    hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + CTRL + down",  hl.dsp.window.move({ workspace = "e+1" }))

-- Special music workspace
hl.bind(mainMod .. " + O", hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + CTRL + O", hl.dsp.window.move({ workspace = "special:music" }))
hl.bind(mainMod .. " + ALT + O", hl.dsp.exec_cmd(player, {workspace="special:music"}))

-- Move/resize windows
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + CTRL + ALT + left", hl.dsp.window.resize({x=-40, y=0, relative = true}, {repeating = true}))
hl.bind(mainMod .. " + CTRL + ALT + right", hl.dsp.window.resize({x=40, y=0, relative = true}))
hl.bind(mainMod .. " + CTRL + ALT + up", hl.dsp.window.resize({x=0, y=-30, relative = true}))
hl.bind(mainMod .. " + CTRL + ALT + down", hl.dsp.window.resize({x=0, y=30, relative = true}))

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"), { locked = true })
