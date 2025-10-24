local wezterm = require("wezterm")
local act = wezterm.action

return {
	enable_wayland = true,
	color_scheme = "Catppuccin Mocha",
	font = wezterm.font_with_fallback({ "JetBrainsMono Nerd Font", "Noto Color Emoji" }),
	font_size = 14.0,

	-- Onglets
	use_fancy_tab_bar = true,
	hide_tab_bar_if_only_one_tab = true,
	tab_bar_at_bottom = true,

	-- Sélection & collage
	-- copy_on_select = true, -- met la sélection dans le clipboard
	mouse_bindings = {
		-- clic milieu = coller depuis la primary selection (comme X11)
		{
			event = { Down = { streak = 1, button = "Middle" } },
			mods = "NONE",
			action = act.PasteFrom("PrimarySelection"),
		},
	},
	keys = {
		{ key = "t", mods = "CTRL|SHIFT", action = act.SpawnTab("CurrentPaneDomain") },
		{ key = "w", mods = "CTRL|SHIFT", action = act.CloseCurrentTab({ confirm = true }) },
		{ key = "c", mods = "CTRL|SHIFT", action = act.CopyTo("Clipboard") },
		{ key = "v", mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },
	},
}
