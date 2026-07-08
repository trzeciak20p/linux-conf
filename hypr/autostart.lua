-- AUTOSTART
hl.on("hyprland.start", function () 
	hl.exec_cmd("waybar")
	hl.exec_cmd("hyprpaper")
	--hl.exec_cmd("np-applet --indicator")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("systemctl --user start" ..  polkit)
	hl.exec_cmd("hyprsunset")
	hl.exec_cmd("eww daemon")
	--hl.exec_cmd("eww open bar")

	hl.exec_cmd("firefox")
	hl.exec_cmd(discord, {workspace="5"})

	-- THEMES
	hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'") --for GTK4 apps
	hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'")  --for GTK# apps
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

	hl.exec_cmd("systemctl --user start hyprland-session.target")
end)

-- AUTOSTOP
hl.on("hyprland.shutdown", function()
    os.execute("systemctl --user stop hyprland-session.target && sleep 0.1")
    -- uses a blocking exec function and sleeps a bit to give things time to close
    -- you might also want to kill troublesome/crashing non-systemd background services here:
    -- os.execute("pkill wallpaperthing; systemctl --user stop hyprland-session.target && sleep 0.1")
end)
