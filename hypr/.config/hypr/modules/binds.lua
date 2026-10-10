---------------------
---- KEYBINDINGS ----
---------------------

-- See https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- Programs used by the binds below (shared with other modules)
local programs = require("modules.variables")
local terminal = programs.terminal
local fileManager = programs.fileManager
local menu = programs.menu
local wallpaperManager = programs.wallpaperManager

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- With the scrolling layout, when a window is fullscreen/maximized the focused
-- window is "stuck": by default hl.dsp.focus({ direction }) only seeks other
-- monitors. Enabling this lets SUPER + A / D switch to the other windows on the
-- same workspace even while one of them is maximized.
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
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(wallpaperManager))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("localsend"))

---------------------
---- WINDOW MANAGEMENT ----
---------------------
local closeWindowBind = hl.bind(mainMod .. " + X", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
-- Use mode = "fullscreen" instead to cover the entire screen (bars included).
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
--hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
--hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-------------------------------
---- FOCUS / WINDOW MOVEMENT ----
-------------------------------
-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + a", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + d", hl.dsp.focus({ direction = "right" }))
--hl.bind(mainMod .. " + w",    hl.dsp.focus({ direction = "up" }))
--hl.bind(mainMod .. " + s",  hl.dsp.focus({ direction = "down" }))

-- Mover janelas de uma mesma workspace
hl.bind(mainMod .. " + SHIFT + a", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + d", hl.dsp.window.move({ direction = "right" }))
--hl.bind(mainMod .. " + SHIFT + w", hl.dsp.window.move({ direction = "up" }))
--hl.bind(mainMod .. " + SHIFT + s", hl.dsp.window.move({ direction = "down" }))

-----------------
---- WORKSPACES ----
-----------------
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

----------------
---- UTILITIES ----
----------------
--ignorar notificacao
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("makoctl dismiss"))
--tira print
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("hyprshot -m region -o ~/Imagens/screenshots/"))
--area de transferencia
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(
	mainMod .. " + ALT + V",
	hl.dsp.exec_cmd("cliphist wipe && cliphist list | wofi --dmenu | cliphist decode | wl-copy")
)
-- tira print e extrai o texto da imagem
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("/home/guilherme/.cargo/bin/printext por+eng"))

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
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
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
