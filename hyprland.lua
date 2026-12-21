require("keybinds")
require("rules")

hl.env("JBR_FORCE_WAYLAND", "1")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")

hl.on("hyprland.start", function()
	hl.exec_cmd("wl-paste --watch cliphist store")
end)

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "auto-down",
	scale = 1.0,
})

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto-up",
	scale = 1.0,
})

hl.config({
	binds = {
		allow_workspace_cycles = true,
		workspace_back_and_forth = true,
	},

	cursor = {
		inactive_timeout = 0.500000,
	},

	decoration = {
		active_opacity = 1.0,
		inactive_opacity = 0.65,
		rounding = 0,
		blur = {
			new_optimizations = true,
			xray = true,
		},
	},

	general = {
		border_size = 0,
		gaps_in = 0,
		gaps_out = 0,
		layout = "master",
	},

	group = {
		groupbar = {
			gaps_in = 5,
			gaps_out = 0,
			render_titles = false,
		},
	},

	input = {
		touchpad = {
			natural_scroll = true,
		},
		follow_mouse = 3,
		kb_layout = "us,ru",
		kb_options = "grp:win_space_toggle",
		repeat_delay = 300,
		repeat_rate = 40,
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
		allow_session_lock_restore = true,
		disable_splash_rendering = true,
	},
})

-- DMS Include Configs
require("dms.binds")
require("dms.binds-user")
require("dms.animations")
require("dms.layout")
require("dms.windowrules")
require("dms.cursor")
require("dms.outputs")
require("dms.input")
require("dms.colors")
