-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("sh -c 'pgrep -x awww-daemon >/dev/null || { awww-daemon & sleep 0.5; }; waypaper --restore'")
	hl.exec_cmd("mako")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("openrgb -d 'HyperX Fury RGB' -m Static -c 000000")
end)
