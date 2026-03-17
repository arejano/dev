local wezterm = require 'wezterm'


local window_frame = {
  font = wezterm.font { family = 'Incosolata', weight = 'Bold' },
  font_size = 10,
  active_titlebar_bg = '#252623',
  inactive_titlebar_bg = '#252623'
}


return window_frame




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


-- key = "L",
-- mods = 'CTRL',
-- action = wezterm.action_callback(function(window, pane)
-- pane:send_text("cls \r")
-- end)
-- },


-- {
-- 	key = '[',
-- 	mods = 'CTRL|ALT',
-- 	action = act.Multiple {
-- 		act.ActivatePaneDirection 'Up',
-- 		act.EmitEvent 'reload-helix'
-- 	}
-- },
