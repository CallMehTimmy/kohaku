local Theme = require("../Core/Theme")

local SettingsTab = {}

local EASING = { "Exponential", "Quad", "Cubic", "Quart", "Quint", "Sine", "Circular", "Back", "Linear" }
local FONT_SIZES = { "11 px", "12 px", "13 px", "14 px", "15 px", "16 px" }
local SCALES = { Auto = 1, ["100%"] = 1, ["125%"] = 1.22, ["150%"] = 1.464, ["175%"] = 1.708, ["200%"] = 1.952 }
local SCALE_ORDER = { "Auto", "100%", "125%", "150%", "175%", "200%" }
local AUTOLOAD = "_autoload"

local function buildStore(library, section, spec)
	local store = spec.Store

	local list = section:AddList({ Height = spec.Height, Options = spec.Names() })
	local nameInput = section:AddInput({ Placeholder = spec.Placeholder })
	list:OnChanged(function(name)
		if name then
			nameInput:Set(spec.Display(name), true)
		end
	end)

	local function selected()
		local name = nameInput.Value ~= "" and nameInput.Value or list.Value
		return name and spec.Display(name)
	end
	local function refresh()
		list:SetOptions(spec.Names())
	end

	local autoload = section:AddLabel({ Text = "Autoload: None" })
	local function renderAutoload()
		local saved = store:Read(AUTOLOAD)
		autoload:SetText("Autoload: " .. (saved and saved.Name or "None"))
	end

	section:AddButtonRow({
		{
			Text = "Load",
			Callback = function()
				local name = selected()
				if name and spec.Load(name) then
					library:Notify(spec.Noun .. " Loaded", name)
				end
			end,
		},
		{
			Text = "Save",
			Callback = function()
				local name = selected()
				if name then
					spec.Save(name)
					refresh()
					library:Notify(spec.Noun .. " Saved", name)
				end
			end,
		},
		{
			Text = "Delete",
			Callback = function()
				local name = selected()
				if name then
					store:Delete(name)
					refresh()
				end
			end,
		},
	})
	autoload.Root.LayoutOrder = section:NextOrder()
	section:AddButtonRow({
		{
			Text = "Set Autoload",
			Callback = function()
				local name = selected()
				if name then
					store:Write(AUTOLOAD, { Name = name })
					renderAutoload()
				end
			end,
		},
		{
			Text = "Clear",
			Callback = function()
				store:Delete(AUTOLOAD)
				renderAutoload()
			end,
		},
	})

	renderAutoload()
	local saved = store:Read(AUTOLOAD)
	if saved then
		task.defer(spec.Load, saved.Name)
	end
end

local function buildMenu(library, window, section)
	local theme, animator = library.Theme, library.Animator

	section:AddKeybind({
		Text = "Menu Bind",
		Default = Enum.KeyCode.Insert,
		Mode = "Toggle",
		Order = 0,
		Flag = "menu_bind",
		Callback = function(active)
			window:SetVisible(active)
		end,
	}).Binding:SetActive(true)

	section:AddToggle({
		Text = "Watermark",
		Default = true,
		Flag = "menu_watermark",
		Callback = function(value)
			library.Watermark:SetVisible(value)
		end,
	})
	section:AddToggle({
		Text = "Keybind List",
		Default = true,
		Flag = "menu_keybind_list",
		Callback = function(value)
			library.KeybindList:SetVisible(value)
		end,
	})
	section:AddToggle({
		Text = "Active Keybinds Only",
		Tooltip = "Hide binds that are not currently active",
		Flag = "menu_active_keybinds",
		Callback = function(value)
			library.KeybindList:SetActiveOnly(value)
		end,
	})
	section:AddToggle({
		Text = "Notifications",
		Default = true,
		Flag = "menu_notifications",
		Callback = function(value)
			library.Notifications.Enabled = value
		end,
	})
	section:AddToggle({
		Text = "Optimised Dragging",
		Flag = "menu_optimised_drag",
		Callback = function(value)
			window.OptimisedDragging = value
		end,
	})
	section:AddToggle({
		Text = "Optimised Resizing",
		Flag = "menu_optimised_resize",
		Callback = function(value)
			window.OptimisedResizing = value
		end,
	})
	section:AddSlider({
		Text = "Animation Speed",
		Min = 0.05,
		Max = 1.5,
		Step = 0.05,
		Default = animator.Duration,
		Suffix = "s",
		Flag = "menu_animation_speed",
		Callback = function(value)
			animator.Duration = value
		end,
	})
	section:AddDropdown({
		Text = "Easing Style",
		Options = EASING,
		Default = animator.Style.Name,
		Flag = "menu_easing",
		Callback = function(value)
			animator.Style = Enum.EasingStyle[value]
		end,
	})
	library.FontDropdown = section:AddDropdown({
		Text = "Font",
		Options = Theme.FontOrder,
		Default = theme.FontName,
		Flag = "menu_font",
		Callback = function(value)
			theme:SetFont(value)
		end,
	})
	section:AddDropdown({
		Text = "Font Size",
		Options = FONT_SIZES,
		Default = theme.FontSize .. " px",
		Flag = "menu_font_size",
		Callback = function(value)
			theme:SetFont(nil, tonumber(string.match(value, "%d+")))
		end,
	})
	section:AddDropdown({
		Text = "DPI Scale",
		Options = SCALE_ORDER,
		Default = "100%",
		Flag = "menu_dpi",
		Callback = function(value)
			library:SetScale(SCALES[value])
		end,
	})
	section:AddButtonRow({
		{
			Text = "Reset Positions",
			Callback = function()
				window:ResetPosition()
				library.Watermark:ResetPosition()
				library.KeybindList:ResetPosition()
			end,
		},
		{
			Text = "Unload",
			Callback = function()
				library:Unload()
			end,
		},
	})
end

local function buildColors(library, window, section)
	local theme = library.Theme
	local pickers = {}

	local function color(container, text, token, inset)
		local component = container:AddColorPicker({
			Text = text,
			Default = theme.Colors[token],
			Icon = inset ~= nil,
			LabelInset = inset,
			Callback = function(value)
				if theme.Colors[token] ~= value then
					theme:Set(token, value)
				end
			end,
		})
		pickers[token] = component.Picker
	end

	local accent = section:AddFolder({ Text = "Accent" })
	color(accent, "Main", "Accent")
	color(accent, "Shimmer", "Shimmer")
	accent:AddSlider({
		Text = "Speed",
		Min = 0,
		Max = 2.5,
		Step = 0.1,
		Default = theme.ShimmerSpeed,
		Suffix = "x",
		Callback = function(value)
			theme.ShimmerSpeed = value
		end,
	})
	accent:AddSlider({
		Text = "Glow Size",
		Min = 0,
		Max = 16,
		Step = 1,
		Default = theme.GlowSize,
		Suffix = " px",
		Callback = function(value)
			theme:SetGlowSize(value)
		end,
	})

	local title = section:AddFolder({ Text = "Animate Title" })
	title:AddToggle({
		Text = "Enabled",
		Default = window.AnimateTitle,
		Callback = function(value)
			window.AnimateTitle = value
		end,
	})
	title:AddSlider({
		Text = "Speed",
		Min = 0.5,
		Max = 10,
		Step = 0.5,
		Default = window.TitleSpeed,
		Suffix = "x",
		Callback = function(value)
			window.TitleSpeed = value
		end,
	})

	color(section, "Background", "Background", 14)
	color(section, "Outline", "Outline", 14)

	local text = section:AddFolder({ Text = "Text" })
	color(text, "Primary", "Text")
	color(text, "Dim", "TextDim")
	color(text, "Muted", "TextMuted")

	local elements = section:AddFolder({ Text = "Elements" })
	color(elements, "Checkbox", "Field")
	color(elements, "Field", "Inset")
	color(elements, "Button", "Button")
	color(elements, "Slider Track", "Track")
	color(elements, "Border", "Border")
	color(elements, "Header", "Header")
	color(elements, "Inactive Tab", "TabInactive")

	local popups = section:AddFolder({ Text = "Popups" })
	color(popups, "Background", "Popup")

	local hud = section:AddFolder({ Text = "HUD" })
	color(hud, "Background", "Hud")

	theme.Changed:Connect(function(token, value)
		local picker = pickers[token]
		if picker and picker.Color ~= value then
			picker:Set(value, nil, true)
		end
	end)
end

function SettingsTab.build(library, window, name)
	local tab = window:AddTab(name)
	local state, themeStore, theme = library.State, library.ThemeStore, library.Theme

	buildStore(library, tab:AddSection({ Title = "Configs", Side = "Left" }), {
		Store = state,
		Noun = "Config",
		Height = 112,
		Placeholder = "Config Name...",
		Names = function()
			local names = {}
			for _, saved in state:List() do
				table.insert(names, saved .. ".cfg")
			end
			return names
		end,
		Display = function(listed)
			return (string.gsub(listed, "%.cfg$", ""))
		end,
		Save = function(config)
			library:SaveConfig(config)
			window:SetConfigName(config)
		end,
		Load = function(config)
			local loaded = library:LoadConfig(config)
			if loaded then
				window:SetConfigName(config)
			end
			return loaded
		end,
	})
	buildMenu(library, window, tab:AddSection({ Title = "Menu", Side = "Left", Fill = true }))

	buildStore(library, tab:AddSection({ Title = "Themes", Side = "Right" }), {
		Store = themeStore,
		Noun = "Theme",
		Height = 90,
		Placeholder = "Theme Name...",
		Names = function()
			local names = table.clone(Theme.PresetOrder)
			for _, saved in themeStore:List() do
				if not table.find(names, saved) then
					table.insert(names, saved)
				end
			end
			return names
		end,
		Display = function(listed)
			return listed
		end,
		Save = function(themeName)
			themeStore:Write(themeName, theme:Export())
		end,
		Load = function(themeName)
			local saved = themeStore:Read(themeName)
			if saved then
				theme:Import(saved)
				return true
			end
			if Theme.Presets[themeName] then
				theme:Apply(themeName)
				return true
			end
			return false
		end,
	})
	buildColors(library, window, tab:AddSection({ Title = "Colors", Side = "Right", Fill = true, Inset = true }))

	return tab
end

return SettingsTab
