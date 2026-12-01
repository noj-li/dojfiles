-- config author's: noj
-- version: 1.0.3
-- NOTE: rework

------------------
---- MONITORS ----
------------------

hl.monitor({
	output   = "eDP-1",
	mode     = "1366x768@60",
	position = "1920x0",
	scale    = "1",
	disabled  = true
})

hl.monitor({
	output   = "HMDI-A-1",
	mode     = "1920x1080@120",
	position = "0x0",
	scale    = "1"
})

---------------------
---- MY PROGRAMS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local terminal = "foot"
local fileManager = "thunar"
local menu = "rofi -show combi -combi-modes \"run,window\" -,odes combi"
local browser = "librewolf"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
		hl.exec_cmd("waybar")
		hl.exec_cmd("hyprpaper")
		end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 1,
        gaps_out = 1,
        border_size = 2,

        col = {
            active_border   = "rgb(999999)",
            inactive_border = "rgb(424153)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "scrolling",
    },

    decoration = {
	    rounding       = 0,
	    rounding_power = 1,
	    active_opacity   = 1.0,
	    inactive_opacity = 0.69,

	    blur = {
		    enabled   = true,
		    size      = 3,
		    passes    = 1,
		    vibrancy  = 0.1696,
	    },
    },

    animations = {
	    enabled = true,
    },
})

require("animations")

------------------
----  LAYOUT  ----
------------------

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

hl.bind(mainMod .. " + SHIFT + h ", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + SHIFT + l ", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + CONTROL + h ", hl.dsp.layout("colresize -0.13"))
hl.bind(mainMod .. " + CONTROL + l ", hl.dsp.layout("colresize +0.13"))
hl.bind(mainMod .. " + CONTROL + COMMA ", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + CONTROL + PERIOD ", hl.dsp.layout("swapcol r"))

---------------
---- INPUT ----
---------------

hl.config({
	input = {

		kb_layout  = "br",
		kb_variant = "",
		kb_model   = "",
		kb_options = "",
		kb_rules   = "",

		repeat_rate = 35,
		repeat_delay = 200,
		follow_mouse = 1,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
		touchpad = {
			disable_while_typing = true,
			tap_to_click = true,
			natural_scroll = false,
		},
	},
	binds = {
		drag_threshold = 10,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true }) 
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true }) 
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))

--- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- To switch between windows in a floating workspace:
hl.bind("SUPER + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end
-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

local browser_rule = hl.window_rule({
	name = "browser-on-ws2",
	match = { class = "^(librewolf)$" },
	workspace = "2 silent"
})

local obsidian_rule = hl.window_rule({
	name = "obsidian-on-ws2",
	match = { class = "^(md.obsidian.Obsidian)$" }, 
	workspace = "2 silent"
})

local thunar_rule = hl.window_rule({
	name = "thunar-as-float",
	match = { class = "^(thunar)$" },
	float = true,
	pin = true,
	size = { 800, 600 },
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" }
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

browser_rule:set_enabled(true)
obsidian_rule:set_enabled(true)
thunar_rule:set_enabled(true)
