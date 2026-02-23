local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.font = wezterm.font("MesloLGS Nerd Font Mono", { weight = "Regular", stretch = "Normal", style = "Normal" })
config.color_scheme = "rose-pine"

config.hyperlink_rules = {
	{
		-- Linkify things that look like URLs
		-- This is actually the default if you don't specify any hyperlink_rules
		regex = "\\b\\w+://(?:[\\w.-]+)\\.[a-z]{2,15}\\S*\\b",
		format = "$0",
	},
	{
		-- Make task, diff and paste numbers clickable
		regex = "\\b([tTdDpP]\\d+)\\b",
		format = "https://fburl.com/b/$1",
	},
}

-- See: https://wezfurlong.org/wezterm/quickselect.html
config.quick_select_patterns = {
	-- Make task, diff and paste numbers quick-selectable
	"\\b([tTdDpP]\\d+)\\b",
}

config.check_for_updates = true
config.check_for_updates_interval_seconds = 86400
config.show_update_window = true
config.initial_cols = 180
config.initial_rows = 45
return config
