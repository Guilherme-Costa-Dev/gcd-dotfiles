---------------------
---- KEYBINDINGS ----
---------------------

local programs = require("modules.variables")
local terminal = programs.terminal
local fileManager = programs.fileManager
local menu = programs.menu
local mainMod = programs.mainMod

hl.config({
	binds = {
		movefocus_cycles_fullscreen = true,
	},
})

-------------------------------
---- APPLICATIONS / LAUNCHERS ----
-------------------------------
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
-- wallpaper manager with quickshell
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("qs -n -c wallpaper"))
--area de transferencia
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
--tira print
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("hyprshot -m region -o ~/Imagens/screenshots/"))
-- tira print e extrai o texto da imagem
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd("/home/guilherme/.cargo/bin/printext por+eng"))
-- apps menu
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))

---------------------
---- WINDOW MANAGEMENT ----
---------------------
local closeWindowBind = hl.bind(mainMod .. " + X", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + a", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + d", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + w", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + s", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + a", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + d", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SHIFT + w", hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + SHIFT + s", hl.dsp.window.move({ workspace = "+1" }))

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))


----------------------
---- SESSION / POWER ----
----------------------
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

--------------------------------------
---- MULTIMEDIA (VOLUME / BRIGHTNESS) ----
--------------------------------------
-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

------------------------------
---- MEDIA PLAYBACK (playerctl) ----
------------------------------
-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
