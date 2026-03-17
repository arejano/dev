local time = os.date("%X", os.time())
local hour = tonumber(string.sub(time, 1, 2))

local wezterm = require 'wezterm'
local act = wezterm.action
local mux = wezterm.mux

local window_frame = require 'window_frame'
print("printando o window frame", window_frame)

-- Magic Methods

local projects_path = "c:/projects/"
local npr = "npm run dev"

local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

-- config.color_scheme = "Gruvbox light, medium (base16)"


-- config.color_scheme = "Catppuccin Mocha"
config.color_scheme = "Catppuccin Frappe"
-- config.color_scheme = "Catppuccin Macchiato"
-- config.color_scheme = "Catppuccin Latte"
-- config.color_scheme = "Batman"

config.default_cwd = "c:/projects"
config.font_size = 12.

config.window_frame = {
	-- The font used in the tab bar.
	-- Roboto Bold is the default; this font is bundled
	-- with wezterm.
	-- Whatever font is selected here, it will have the
	-- main font setting appended to it to pick up any
	-- fallback fonts you may have used there.
	font = wezterm.font { family = 'Inconsolata', weight = 'Bold' },

	-- The size of the font in the tab bar.
	-- Default to 10.0 on Windows but 12.0 on other systems
	font_size = 10.0,

	-- The overall background color of the tab bar when
	-- the window is focused
	active_titlebar_bg = '#252623',

	-- The overall background color of the tab bar when
	-- the window is not focused
	inactive_titlebar_bg = '#252623',
}

config.enable_tab_bar = true
-- config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"
config.use_fancy_tab_bar = false
config.status_update_interval = 1000
config.tab_bar_at_bottom = false

config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

-- timeout_milliseconds defaults to 1000 and can be omitted
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

-- local key_tables = {
-- 	resize_pane = {
-- 		{ key = "k",      action = act.AdjustPaneSize({ 'Up', 1 }) },
-- 		{ key = "j",      action = act.AdjustPaneSize({ 'Down', 1 }) },
-- 		{ key = "h",      action = act.AdjustPaneSize({ 'Left', 1 }) },
-- 		{ key = "l",      action = act.AdjustPaneSize({ 'Right', 1 }) },
-- 		{ key = "Escape", action = 'PopKeyTable' },
-- 		{ key = "q",      action = 'PopKeyTable' },
-- 	}
-- }

config.keys = {
	-- {
	-- key = "L",
	-- mods = 'CTRL',
	-- action = wezterm.action_callback(function(window, pane)
	-- pane:send_text("cls \r")
	-- end)
	-- },
	{
		key = "H",
		mods = 'CTRL|SHIFT',
		action = wezterm.action_callback(function(window, pane)
			local tab = window:active_tab()

			pane:send_text("spf\r")
			wezterm.sleep_ms(100)

			pane:split { direction = "Right", size = 0.70, args = { "hx" } }

			wezterm.sleep_ms(100)

			window:perform_action(wezterm.action.ActivatePaneDirection "Left", pane)
			pane:send_text("spf\r")

			pane:split { direction = "Bottom", size = 0.2 }
		end)
	},
	-- { key = "p", mods = "LEADER",  action = act.ActivateKeyTable({
	-- name = 'resize_pane',
	-- one_shot = false,
	-- timeout_miliseconds = 1000,
	-- })},
	{ key = "F1", mods = 'NONE',   action = 'ActivateCopyMode' },
	{ key = "F2", mods = 'NONE',   action = act.ActivateCommandPalette },
	{ key = "F3", mods = 'NONE',   action = act.ShowLauncherArgs({ flags = "FUZZY|TABS" }) },
	{ key = 'h',  mods = 'LEADER', action = act.ActivateTabRelative(-1) },
	{ key = 'l',  mods = 'LEADER', action = act.ActivateTabRelative(1) },
	{ key = '[',  mods = 'CTRL',   action = act.ActivateTabRelative(-1) },
	{ key = ']',  mods = 'CTRL',   action = act.ActivateTabRelative(1) },
	{ key = 't',  mods = 'LEADER', action = act.ShowTabNavigator },
	-- SUPER TABS
	-- { key = "c",  mods = 'LEADER', action = act.CopyTo('Clipboard') },

	-- Workspaces
	{ key = "w",  mods = "LEADER", action = act.ShowLauncherArgs { flags = "FUZZY|WORKSPACES" } },
	-- End Workspaces

	{
		key = '|',
		mods = 'LEADER|SHIFT',
		action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
	},
	{
		key = '%',
		mods = 'LEADER|SHIFT',
		action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
	},
	-- Send "CTRL-A" to the terminal when pressing CTRL-A, CTRL-A
	{
		key = 'a',
		mods = 'LEADER|CTRL',
		action = wezterm.action.SendKey { key = 'a', mods = 'CTRL' },
	},
	-- MovePanes
	{
		key = 'h',
		mods = 'META',
		action = act.ActivatePaneDirection 'Left',
	},
	{
		key = 'l',
		mods = 'META',
		action = act.ActivatePaneDirection 'Right',
	},
	{
		key = 'k',
		mods = 'META',
		action = act.ActivatePaneDirection 'Up',
	},
	{
		key = 'j',
		mods = 'META',
		action = act.ActivatePaneDirection 'Down',
	},
	{
		key = 'l',
		mods = 'CTRL|ALT',
		action = act.MoveTabRelative(1)
	},
	{
		key = 'h',
		mods = 'CTRL|ALT',
		action = act.AdjustPaneSize { 'Left', 1 }
	},

	{
		key = 'j',
		mods = 'CTRL|ALT',
		action = act.AdjustPaneSize { 'Down', 1 }
	},
	{
		key = 'k',
		mods = 'CTRL|ALT',
		action = act.AdjustPaneSize { 'Up', 1 }
	},
	{
		key = 'l',
		mods = 'CTRL|ALT',
		action = act.AdjustPaneSize { 'Right', 1 }
	},
	{
		key = 'f',
		mods = 'ALT',
		action = "ToggleFullScreen",
	},
	{
		key = '[',
		mods = 'CTRL|ALT',
		action = act.Multiple {
			act.ActivatePaneDirection 'Up',
			act.EmitEvent 'reload-helix'
		}
	},

	{ key = '1', mods = 'ALT', action = act.ActivateTab(1 - 1) },
	{ key = '2', mods = 'ALT', action = act.ActivateTab(2 - 1) },
	{ key = '3', mods = 'ALT', action = act.ActivateTab(3 - 1) },
	{ key = '4', mods = 'ALT', action = act.ActivateTab(4 - 1) },
	{ key = '5', mods = 'ALT', action = act.ActivateTab(5 - 1) },
	{ key = '6', mods = 'ALT', action = act.ActivateTab(6 - 1) },
	{ key = '7', mods = 'ALT', action = act.ActivateTab(7 - 1) },
	{ key = '8', mods = 'ALT', action = act.ActivateTab(8 - 1) },
	{ key = '9', mods = 'ALT', action = act.ActivateTab(9 - 1) },


	{
		key = 'R',
		mods = 'CTRL|SHIFT',
		action = act.SplitVertical { domain = 'CurrentPaneDomain',
			label = 'Front-estrutura pedagogica && npm run',
			cwd = projects_path .. "estrutura-pedagogica",
			args = { 'npm', 'run', 'dev' }
			-- args = 'dir'
		},
	},
	{
		key = "w",
		mods = "CTRL|SHIFT",
		action = act.CloseCurrentPane { confirm = true },
	},

	{
		key = "d",
		mods = "CTRL|SHIFT",
		action = wezterm.action_callback(function(window, pane)
			-- Foca o split abaixo
			window:perform_action(wezterm.action.ActivatePaneDirection "Down", pane)

			-- Espera um pouquinho pra ter certeza que o foco mudou
			wezterm.sleep_ms(100)

			-- Pega o novo pane ativo e envia o comando
			local new_pane = window:active_pane()

			-- new_pane:send_key({
			-- 	key = "c",
			-- 	mods = "CTRL",
			-- })

			new_pane:send_text("run.bat\r")
			-- new_pane:send_text("love .\r")


			-- Volta pro split anterior (pra cima)
			window:perform_action(wezterm.action.ActivatePaneDirection "Up", new_pane)
		end),
	},

}


wezterm.on('gui-startup', function()
	local tab_code, _, window = mux.spawn_window {
		cwd = 'c:/projects',
	}
	window:gui_window():maximize()

	tab_code:set_title "code"

	-- Files
	local tab_files, _, _ = window:spawn_tab {
		cwd = 'c:/Users/arejano',
		-- args = {'hx'}
	}
	tab_files:set_title "config"

	-- Documentacao-Pedagogica
	local tab_doc, _, _ = window:spawn_tab {
		cwd = 'c:/projects/documentacao-pedagogica/frontend',
		-- args = {'hx'}
	}
	tab_doc:set_title "doc-ped"

	-- -- Documentacao-Pedagogica
	-- local tab_gestao_master, doc_notas, window = window:spawn_tab {
	-- 	cwd = 'c:/projects/gestao-master',
	-- 	-- args = {'hx'}
	-- }
	-- tab_gestao_master:set_title "gestao-master"

	-- Aulas
	local tab_aulas_back, _, _ = window:spawn_tab {
		cwd = 'c:/projects/aulas/',
		-- args = {'hx'}
	}
	tab_aulas_back:set_title "aulas"

	-- Portal
	local tab_portal, _, _ = window:spawn_tab {
		cwd = 'c:/projects/portal-eleva-clean',
		-- args = {'hx'}
	}
	tab_portal:set_title "portal"

	-- Zpush
	local tab_zpush, _, _ = window:spawn_tab {
		cwd = 'c:/projects/zpush',
		-- args = {'hx'}
	}
	tab_zpush:set_title "zpush"


	local tab_user, _, _ = window:spawn_tab {
		cwd = 'c:/Users/arejano',
		-- args = {'hx .wezterm.lua'}
	}
	tab_user:set_title "user"

	--Tab, panel, window
	local play_tab, _, _ = window:spawn_tab {
		cwd = projects_path .. 'estrutura-pedagogica',
		-- args = {'hx'}
	}
	play_tab:set_title "estr-ped"

	-- Notas
	local tab_notas, _, _ = window:spawn_tab {
		cwd = 'c:/projects/notas/',
		-- args = {'hx'}
	}
	tab_notas:set_title "notas"


	-- local tab_aulas_front, aulas_front, window = window:spawn_tab {
	-- 	cwd = 'c:/projects/',
	-- 	-- args = {'hx'}
	-- }
	-- tab_aulas_front:set_title "aulas-front"


	-- Notas
	-- local tab_notas, notas, window = window:spawn_tab {
	-- 	cwd = 'c:/projects/notas/frontend',
	-- 	-- args = {'hx'}
	-- }
	-- tab_notas:set_title "notas-front"

	-- Notas-Back
	-- local tab_portal, portal, window = window:spawn_tab {
	-- 	cwd = 'c:/projects/notas/backend',
	-- 	-- args = {'hx'}
	-- }
	-- tab_portal:set_title "notas-back"

	-- Portal
	-- local tab_portal, portal, window = window:spawn_tab {
	-- 	cwd = 'c:/projects/portal/',
	-- 	-- args = {'hx'}
	-- }
	-- tab_portal:set_title "portal"
end)


wezterm.on("update-status", function(window, pane)
	-- Workspace name
	local stat = window:active_workspace()
	local stat_color = "#f7768e"

	-- Trocar a cor baseada na hora do dia para usar light theme caso apos as 06am
	if hour > 6 then stat_color = "#FFF" end

	-- It's a little silly to have workspace name all the time
	-- Utilize this to display LDR or current key table name
	if window:active_key_table() then
		stat = window:active_key_table()
		stat_color = "#7dcfff"
	end
	if window:leader_is_active() then
		stat = "LDR"
		stat_color = "#bb9af7"
	end

	-- Current working directory
	-- local basename = function(s)
	-- 	-- Nothing a little regex can't fix
	-- 	return string.gsub(s, "(.*[/\\])(.*)", "%2")
	-- end
	-- -- CWD and CMD could be nil (e.g. viewing log using Ctrl-Alt-l). Not a big deal, but check in case
	-- local cwd = pane:get_current_working_dir()
	-- cwd = cwd and basename(cwd) or ""
	-- -- Current command
	-- local cmd = pane:get_foreground_process_name()
	-- cmd = cmd and basename(cmd) or ""

	-- Time
	-- local time = wezterm.strftime("%H:%M")

	-- Left status (left of the tab line)
	window:set_left_status(wezterm.format({
		-- { Foreground = { Color = stat_color } },
		-- { Text = "  " },
		-- { Text = wezterm.nerdfonts.oct_table .. "  " .. stat },
		-- { Text = wezterm.nerdfonts.fa_code .. "  " .. stat },
		-- { Text = " |" },
	}))
	-- local foreground_color = "#FFF"

	-- if hour > 6 then foreground_color = "#000" end

	-- Right status
	window:set_right_status(wezterm.format({
		-- Wezterm has a built-in nerd fonts
		-- https://wezfurlong.org/wezterm/config/lua/wezterm/nerdfonts.html
		-- { Text = wezterm.nerdfonts.md_folder .. "  " .. cwd },
		-- { Text = " | " },
		-- { Foreground = { Color = foreground_color } },
		-- { Text = wezterm.nerdfonts.fa_code .. "  " .. cmd },
		"ResetAttributes",
		-- { Text = " | " },
		-- { Text = wezterm.nerdfonts.md_clock .. "  " .. time },
		-- { Foreground = { Color = foreground_color } },
		-- { Text = time },
		-- { Text = "  " },
	}))
end)



return config
