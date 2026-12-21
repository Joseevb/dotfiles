local vars = require("variables")
local mod = vars.mainMod .. " + "
local shift = mod .. "SHIFT + "
local omasnap = os.getenv("HOME") .. "/.local/bin/omasnap"

hl.on("hyprland.start", function()
	local commands = {
		"localsend --hidden",
		"hypridle",
		"kdeconnectd & kdeconnect-indicator",
		"systemctl --user start hyprpolkitagent",
		"tpm-fido",
		"/usr/bin/hyprland-per-window-layout",
		"~/.local/bin/agent-idle-inhibit.sh",
		"/usr/bin/bitwarden-desktop",
	}

	for _, command in ipairs(commands) do
		hl.exec_cmd(command)
	end
end)

-- Restore the pre-Caelestia monitor layout.
hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@100.0",
	position = "1080x427",
	scale = 1,
})

hl.monitor({
	output = "DP-1",
	mode = "1920x1080@60.0",
	position = "0x0",
	scale = 1,
	transform = 3,
})

-- Restore the previous flat mouse profile.
hl.config({
	input = {
		kb_layout = "us,es",
		kb_options = "grp:win_space_toggle,caps:swapescape",
		accel_profile = "flat",
		sensitivity = 0,
	},
})

-- Focus with hjkl and move windows with Shift + hjkl.
for _, bind in ipairs({
	{ key = "h", direction = "l" },
	{ key = "j", direction = "d" },
	{ key = "k", direction = "u" },
	{ key = "l", direction = "r" },
}) do
	hl.bind(mod .. bind.key, hl.dsp.focus({ direction = bind.direction }))
	hl.bind(shift .. bind.key:upper(), hl.dsp.window.move({ direction = bind.direction }))
end

-- Restore the dashboard and the other application shortcuts from the old config.
hl.bind(mod .. "A", hl.dsp.exec_cmd("caelestia shell drawers toggle dashboard"))
hl.bind(mod .. "S", hl.dsp.exec_cmd("vicinae toggle"))
hl.bind(shift .. "S", hl.dsp.exec_cmd("caelestia shell drawers toggle launcher"))
hl.bind(mod .. "V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"))
hl.bind(mod .. "PERIOD", hl.dsp.exec_cmd("emote"))

-- Move the current workspace between monitors, as before.
hl.bind(shift .. "a", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(shift .. "f", hl.dsp.workspace.move({ monitor = "r" }))

-- Move the active window to a specific numbered workspace.
for i = 1, #vars.workspaceKeys do
	hl.bind(shift .. vars.workspaceKeys:sub(i, i), hl.dsp.window.move({ workspace = i }))
end

-- Use Omasnap for native Wayland screenshots.
hl.bind("PRINT", hl.dsp.exec_cmd(omasnap .. " --capture-region"))
hl.bind(shift .. "ALT + S", hl.dsp.exec_cmd(omasnap .. " --capture-fullscreen"))

hl.layer_rule({
	match = { namespace = "^omasnap$" },
	no_anim = true,
	animation = "none",
	no_screen_share = true,
})
