return function(Library)
	local localName = game:GetService("Players").LocalPlayer.Name

	local Window = Library:CreateWindow({
		Title = "kohaku",
		Subtitle = os.date("%b %d, %Y"),
		Build = "Build 1.0",
		Size = UDim2.fromOffset(600, 640),
	})

	local combat = Window:AddTab("Combat")
	do
		local one = combat:AddSection({ Title = "Section 1", Side = "Left", Fill = true })
		one:AddToggle({ Text = "Toggle", Default = true, Flag = "c_toggle" })
		one:AddToggle({ Text = "Enabled Toggle", Default = true, Flag = "c_enabled" })
		one:AddToggle({
			Text = "Tooltip Multiline Toggle",
			Default = true,
			Flag = "c_tooltip",
			Tooltip = "Hover Tooltips Work On Any Element\nAnd Can Span Multiple Lines",
		})

		local prediction = one:AddToggle({ Text = "Prediction", Default = true, Flag = "c_prediction" }):AddGroup()
		prediction:AddToggle({ Text = "Simulation", Default = true, Flag = "c_simulation" })
		prediction:AddToggle({ Text = "Simulation-Shot", Flag = "c_simulation_shot" })
		prediction:AddDropdown({
			Text = "Target",
			Options = { "Off", "Closest", "Lowest Health" },
			Default = "Off",
			Flag = "c_target",
		})

		local assistance = one:AddToggle({ Text = "Assistance", Default = true, Flag = "c_assistance" })
			:AddGroup({ Expanded = false })
		assistance:AddSlider({ Text = "Strength", Min = 0, Max = 100, Default = 40, Suffix = "%", Flag = "c_strength" })
		assistance:AddToggle({ Text = "Visible Only", Default = true, Flag = "c_visible_only" })

		one:AddSlider({ Text = "Integer Slider", Min = 0, Max = 100, Default = 50, Suffix = "%", Flag = "c_integer" })
		one:AddSlider({
			Text = "Float Slider",
			Tooltip = "Hover Tooltips Work On Any Element",
			Min = 0,
			Max = 1000,
			Step = 0.1,
			Default = 320.5,
			Suffix = "m/s",
			Flag = "c_float",
		})
		one:AddSlider({ Text = "Decimal Slider", Min = 0, Max = 2, Step = 0.01, Default = 0.5, Suffix = "s", Flag = "c_decimal" })
		one:AddSlider({
			Text = "String Slider",
			Min = 0,
			Max = 1000,
			Default = 0,
			Special = { [0] = "Inf" },
			Flag = "c_string",
		})
		one:AddRangeSlider({ Text = "Range Slider", Min = 0, Max = 1000, Step = 50, Default = { 250, 750 }, Flag = "c_range" })
		one:AddLabel({
			Text = "This Is A Text Label That Can Also Be Used As A Paragraph. The Quick Brown Fox Jumps "
				.. "Over The Lazy Dog. You Can Also Break Lines\nLike This\nOr Like This",
		})
		one:AddDropdown({
			Text = "Dropdown (Single)",
			Tooltip = "Exactly one option is always selected",
			Options = { "Option 1", "Option 2", "Option 3", "Option 4" },
			Default = "Option 1",
			Flag = "c_single",
		})
		one:AddDropdown({
			Text = "Dropdown (Multi)",
			Options = { "Option 1", "Option 2", "Option 3", "Option 4" },
			Default = { "Option 1", "Option 2" },
			Multi = true,
			Flag = "c_multi",
		})
		one:AddDropdown({
			Text = "Dropdown",
			Options = { "Option 1", "Option 2", "Option 3" },
			Default = "Option 1",
			Flag = "c_dropdown",
		})
		one:AddDropdown({
			Text = "Dropdown (No Default)",
			Options = { "Option 1", "Option 2", "Option 3" },
			AllowNone = true,
			Flag = "c_no_default",
		})

		local two = combat:AddSection({ Title = "Section 2", Side = "Right" })
		two:AddToggle({ Text = "Toggle", Flag = "c2_toggle" }):AddKeybind({ Flag = "c2_toggle_bind" })
		two:AddToggle({ Text = "Enabled Toggle", Default = true, Flag = "c2_enabled" })
			:AddKeybind({ Default = Enum.KeyCode.F, Flag = "c2_enabled_bind" })
		local swatched = two:AddToggle({ Text = "Enabled Toggle", Default = true, Flag = "c2_colors" })
		swatched:AddColorPicker({ Default = Color3.fromRGB(227, 227, 227), Flag = "c2_color_a", Order = 2 })
		swatched:AddColorPicker({ Default = Color3.fromRGB(214, 98, 150), Flag = "c2_color_b", Order = 3 })
		two:AddList({ Search = true, Options = { "Option 1", "Option 2", "Option 3", "Option 4" }, Flag = "c2_list" })

		local tabbed = combat:AddTabbedSection({ Tabs = { "General", "Players", "Extra" }, Side = "Right" })
		local general = tabbed:GetTab("General")
		local large = {}
		for index = 1, 12 do
			large[index] = "Option " .. index
		end
		general:AddDropdown({
			Text = "Dropdown (Large Option Set)",
			Options = large,
			Default = { "Option 1", "Option 4" },
			Multi = true,
			Search = true,
			Flag = "g_large",
		})
		general:AddKeybind({ Text = "Keybind", Default = Enum.KeyCode.F, Mode = "Hold", Flag = "g_bind_a" })
		general:AddKeybind({ Text = "Keybind", Default = Enum.KeyCode.LeftShift, Flag = "g_bind_b" })
		general:AddColorPicker({ Text = "Colorpicker", Default = Color3.fromRGB(227, 227, 227), Flag = "g_color" })
		general:AddButton({
			Text = "Test Notif",
			Callback = function()
				Library:Notify("Aimbot", "Locked Onto Kestrel_Alt")
				Library:Notify("Config Saved")
			end,
		})
		general:AddButtonRow({ { Text = "Button" }, { Text = "Button" } })
		general:AddButtonRow({ { Text = "Button" }, { Text = "Button" }, { Text = "Button" } })
		general:AddInput({ Text = "Input", Placeholder = "Placeholder Here...", Flag = "g_input_a" })
		general:AddInput({ Placeholder = "Placeholder Here...", Flag = "g_input_b" })

		local players = tabbed:GetTab("Players")
		players:AddToggle({ Text = "Ignore Friends", Default = true, Flag = "p_friends" })
		players:AddToggle({ Text = "Ignore Team", Flag = "p_team" })
		players:AddSlider({ Text = "Max Distance", Min = 0, Max = 2000, Step = 50, Default = 1000, Suffix = "m", Flag = "p_distance" })

		local extra = tabbed:GetTab("Extra")
		extra:AddLabel({ Text = "Nothing is shown on this tab in the reference footage." })
	end

	local visuals = Window:AddTab("Visuals")
	do
		local players = visuals:AddSection({ Title = "Players", Side = "Left", Fill = true })
		local boxes = players:AddToggle({ Text = "Boxes", Default = true, Flag = "v_boxes" })
		boxes:AddColorPicker({ Default = Color3.fromRGB(227, 227, 227), Flag = "v_boxes_color" })
		local boxGroup = boxes:AddGroup()
		boxGroup:AddToggle({ Text = "Filled", Default = true, Flag = "v_filled" })
			:AddColorPicker({ Default = Color3.fromRGB(104, 109, 124), Alpha = 77 / 255, Flag = "v_filled_color" })
		boxGroup:AddDropdown({ Text = "Style", Options = { "Full", "Corner" }, Default = "Full", Flag = "v_style" })
		players:AddToggle({ Text = "Names", Default = true, Flag = "v_names" })
			:AddColorPicker({ Default = Color3.fromRGB(227, 227, 227), Flag = "v_names_color" })
		players:AddToggle({ Text = "Health Bar", Default = true, Flag = "v_health" })
		players:AddToggle({ Text = "Distance", Flag = "v_distance" })
		players:AddSlider({ Text = "Render Distance", Min = 0, Max = 5000, Step = 50, Default = 2000, Suffix = "m", Flag = "v_render" })

		local world = visuals:AddSection({ Title = "World", Side = "Right" })
		world:AddToggle({ Text = "Fullbright", Flag = "v_fullbright" })
		world:AddSlider({ Text = "Field Of View", Min = 30, Max = 180, Default = 90, Flag = "v_fov" })
		world:AddDropdown({ Text = "Sky", Options = { "Default", "Day", "Night" }, Default = "Default", Flag = "v_sky" })
	end

	local players = Window:AddTab("Players")
	do
		local roster = {
			{ localName, "None", "Self" }, { "amberline", "Blue", "Neutral" }, { "Bluejay_04", "None", "Neutral" },
			{ "cinderfox", "Red", "Neutral" }, { "Driftwood", "Blue", "Neutral" }, { "EchoVale", "None", "Neutral" },
			{ "frostbyte_9", "Red", "Neutral" }, { "Glimmerwing", "Blue", "Neutral" },
			{ "harbor_lights", "None", "Neutral" }, { "IvoryTusk", "Red", "Neutral" }, { "juniperrr", "Blue", "Neutral" },
			{ "Kestrel_Alt", "Red", "Neutral" }, { "Kitebird", "None", "Neutral" },
		}
		local priorityColors = { Enemy = Color3.fromRGB(214, 84, 84), Friendly = Color3.fromRGB(110, 190, 120) }

		local section = players:AddSection({ Title = "Players", Side = "Full", Fill = true })
		local search = section:AddInput({ Placeholder = "Search Players..." })
		local roster_table = section:AddTable({
			Height = 372,
			Columns = { { Name = "Name", Width = 0.495 }, { Name = "Team", Width = 0.255 }, { Name = "Priority", Width = 0.25 } },
			Rows = roster,
		})

		local split = section:AddSplit({ Ratio = 0.655 })
		local details = split.Left:AddLabel({ Text = "No Player Selected", Color = "TextDim" })
		local priority = split.Right:AddDropdown({
			Text = "Priority",
			Options = { "Neutral", "Friendly", "Enemy" },
			Default = "Neutral",
		})
		split.Right:AddButtonRow({
			{
				Text = "Spectate",
				Callback = function()
					local row = roster_table.Rows[roster_table.Selected]
					if row then
						Library:Notify("Spectating " .. row[1] .. " (Demo)")
					end
				end,
			},
			{
				Text = "Teleport",
				Callback = function()
					Library:Notify("Teleport Is A Demo Button")
				end,
			},
		})

		roster_table:OnChanged(function(index, row)
			details:SetText(string.format(
				"%s (@%s)\nUser Id: %d\nTeam: %s\nHealth: %d / 100",
				row[1], row[1], 1000000000 + index * 190056, row[2], 100 - (index * 17) % 60
			))
			priority:Set(row[3], true)
		end)
		priority:OnChanged(function(value)
			local index = roster_table.Selected
			if index and value then
				roster_table:SetCell(index, 3, value, priorityColors[value])
			end
		end)
		search:OnChanged(function() end)
		search.TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			local query = string.lower(search.TextBox.Text)
			local filtered = {}
			for _, row in roster do
				if query == "" or string.find(string.lower(row[1]), query, 1, true) then
					table.insert(filtered, row)
				end
			end
			roster_table:SetRows(filtered)
		end)
	end

	local misc = Window:AddTab("Misc")
	do
		local movement = misc:AddSection({ Title = "Movement", Side = "Left" })
		movement:AddToggle({ Text = "Enabled", Flag = "m_enabled" })
			:AddKeybind({ Default = Enum.KeyCode.X, Mode = "Hold", Flag = "m_enabled_bind" })
		movement:AddSlider({ Text = "Speed", Min = 16, Max = 100, Default = 16, Flag = "m_speed" })
		movement:AddDropdown({ Text = "Mode", Options = { "Velocity", "CFrame" }, Default = "Velocity", Flag = "m_mode" })
		movement:AddList({ Options = { "Option 1", "Option 2", "Option 3", "Option 4" }, Flag = "m_list" })

		local utility = misc:AddSection({ Title = "Utility", Side = "Right" })
		utility:AddToggle({ Text = "Enabled", Flag = "u_enabled" })
			:AddKeybind({ Default = Enum.KeyCode.C, Mode = "Hold", Flag = "u_enabled_bind" })
		utility:AddSlider({ Text = "Speed", Min = 16, Max = 100, Default = 16, Flag = "u_speed" })
		local numeric
		utility:AddDropdown({
			Text = "Mode",
			Options = { "Velocity", "CFrame" },
			Default = "Velocity",
			Flag = "u_mode",
			Callback = function(mode)
				numeric:SetVisible(mode == "Velocity")
			end,
		})
		numeric = utility:AddInput({ Text = "Input (Numeric)", Placeholder = "0", Numeric = true, Flag = "u_numeric" })
		utility:AddKeybind({ Text = "Keybind (Always)", Default = Enum.KeyCode.V, Mode = "Always", Flag = "u_always" })
		utility:AddDropdown({ Text = "Aim Mode", Options = { "Simple", "Advanced" }, Default = "Simple", Flag = "u_aim" })
		utility:AddButton({
			Text = "Reset Defaults",
			Confirm = true,
			Callback = function()
				Library:Notify("Defaults Restored")
			end,
		})
	end

	Library:AddSettingsTab(Window, "Settings")
	return Window
end
