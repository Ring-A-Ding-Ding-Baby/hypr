hl.window_rule({ match = { initial_class = "org.qutebrowser.qutebrowser" }, workspace = 2 })
hl.window_rule({ match = { initial_class = "steam" }, workspace = 5 })
hl.window_rule({ match = { initial_class = "discord" }, workspace = "special:messenger" })

hl.on("window.open", function(w)
	if w ~= nil and w.class == "discord" then
		hl.dispatch(hl.dsp.window.move({ into_or_create_group = "left", w }))
	end
end)

local workspace_programs = {
	["special:messenger"] = { "Telegram", {} },
	["special:htop"] = { "wezterm start -- htop", {} },
	["special:audio"] = { "wezterm start -- wiremix", {} },
	["special:wifi"] = { "wezterm start -- wifitui", {} },
	["special:bluetooth"] = { "wezterm start -- bluetuith", {} },
	["special:file_manager"] = { "xdg-open ~/", {} },
}

hl.on("workspace.created", function(ws)
	if not ws.is_empty then
		return
	end

	local program = workspace_programs[ws.addressable_name]
	if not program then
		return
	end

	local cmd, rules = table.unpack(program)

	-- Shallow-copy the rules table
	-- Without the copy, it would modify the original table in workspace_programs
	local shallow_rules = {}
	for k, v in pairs(rules) do
		shallow_rules[k] = v
	end
	shallow_rules.workspace = ws.addressable_name .. " silent"

	hl.exec_cmd(cmd, shallow_rules)
end)
