local __DARKLUA_BUNDLE_MODULES={cache={}::any}do do local function __modImpl()return function(Library)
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
end function __DARKLUA_BUNDLE_MODULES.a():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.a if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.a=v end return v.c end end do local function __modImpl()
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Animator = {}
Animator.__index = Animator

function Animator.new()
	return setmetatable({
		Duration = 0.4,
		Style = Enum.EasingStyle.Exponential,
	}, Animator)
end

function Animator:Tween(instance, goal, scale)
	local info = TweenInfo.new(self.Duration * (scale or 1), self.Style, Enum.EasingDirection.Out)
	local tween = TweenService:Create(instance, info, goal)
	tween:Play()
	return tween
end

function Animator:Step(callback)
	return RunService.Heartbeat:Connect(callback)
end

return Animator
end function __DARKLUA_BUNDLE_MODULES.b():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.b if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.b=v end return v.c end end do local function __modImpl()
local Environment = {}

function Environment.get(name)
	local env = getfenv(0)
	local value = env[name]
	if value == nil and typeof(env.getgenv) == "function" then
		value = env.getgenv()[name]
	end
	return value
end

function Environment.fn(name)
	local value = Environment.get(name)
	return typeof(value) == "function" and value or nil
end

return Environment
end function __DARKLUA_BUNDLE_MODULES.c():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.c if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.c=v end return v.c end end do local function __modImpl()
local HttpService = game:GetService("HttpService")

local Environment = __DARKLUA_BUNDLE_MODULES.c()

local Fonts = {}

local function extension(source)
	local path = string.lower(string.gsub(source, "[?#].*$", ""))
	local found = string.match(path, "%.(%a+)$")
	return (found == "otf" or found == "ttf") and found or "ttf"
end

local function ensureFolder(folder)
	local make, exists = Environment.fn("makefolder"), Environment.fn("isfolder")
	if not make then
		return
	end
	local path = ""
	for part in string.gmatch(folder, "[^/]+") do
		path = path == "" and part or path .. "/" .. part
		if not (exists and exists(path)) then
			make(path)
		end
	end
end

function Fonts.load(folder, name, sources)
	local write = Environment.fn("writefile")
	local exists = Environment.fn("isfile")
	local asset = Environment.fn("getcustomasset") or Environment.fn("getsynasset")
	if not (write and asset) then
		return nil, "executor has no writefile / getcustomasset"
	end
	if typeof(sources) == "string" then
		sources = { Regular = sources }
	end
	if typeof(sources) ~= "table" or typeof(sources.Regular) ~= "string" then
		return nil, "expected a url, a file path or { Regular = ..., Bold = ... }"
	end

	local slug = string.gsub(string.lower(name), "[^%w]+", "_")
	slug = string.gsub(string.gsub(slug, "^_+", ""), "_+$", "")

	local function resolve(source, face)
		if string.match(source, "^https?://") then
			local path = string.format("%s/%s_%s.%s", folder, slug, face, extension(source))
			if not (exists and exists(path)) then
				write(path, game:HttpGet(source))
			end
			return asset(path)
		end
		if exists and not exists(source) then
			error(string.format("font file %q not found", source), 0)
		end
		return asset(source)
	end

	local ok, result = pcall(function()
		ensureFolder(folder)
		local regular = resolve(sources.Regular, "regular")
		local bold = sources.Bold and resolve(sources.Bold, "bold") or regular

		local path = string.format("%s/%s.json", folder, slug)
		write(path, HttpService:JSONEncode({
			name = name,
			faces = {
				{ name = "Regular", weight = 400, style = "normal", assetId = regular },
				{ name = "Medium", weight = 500, style = "normal", assetId = regular },
				{ name = "SemiBold", weight = 600, style = "normal", assetId = bold },
				{ name = "Bold", weight = 700, style = "normal", assetId = bold },
			},
		}))
		return asset(path)
	end)
	if not ok then
		return nil, tostring(result)
	end
	return result
end

return Fonts
end function __DARKLUA_BUNDLE_MODULES.d():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.d if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.d=v end return v.c end end do local function __modImpl()
local Signal = {}
Signal.__index = Signal

function Signal.new()
	return setmetatable({ _handlers = {} }, Signal)
end

function Signal:Connect(handler)
	local handlers = self._handlers
	table.insert(handlers, handler)

	return {
		Disconnect = function()
			local index = table.find(handlers, handler)
			if index then
				table.remove(handlers, index)
			end
		end,
	}
end

function Signal:Fire(...)
	for _, handler in table.clone(self._handlers) do
		task.spawn(handler, ...)
	end
end

function Signal:Destroy()
	table.clear(self._handlers)
end

return Signal
end function __DARKLUA_BUNDLE_MODULES.e():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.e if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.e=v end return v.c end end do local function __modImpl()
local UserInputService = game:GetService("UserInputService")

local Signal = __DARKLUA_BUNDLE_MODULES.e()

local Keybinds = {}
Keybinds.__index = Keybinds

Keybinds.Modes = { "Toggle", "Hold", "Always" }

local SHORT_NAMES = {
	LeftShift = "Shift", RightShift = "RShift", LeftControl = "Ctrl", RightControl = "RCtrl",
	LeftAlt = "Alt", RightAlt = "RAlt", MouseButton1 = "MB1", MouseButton2 = "MB2",
	MouseButton3 = "MB3", Return = "Enter", Backspace = "Back", CapsLock = "Caps",
	PageUp = "PgUp", PageDown = "PgDn", One = "1", Two = "2", Three = "3", Four = "4",
	Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0",
}

function Keybinds.keyName(key)
	if not key then
		return "-"
	end
	return SHORT_NAMES[key.Name] or key.Name
end

function Keybinds.keyFromInput(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then
		return input.KeyCode
	end
	local kind = input.UserInputType
	if
		kind == Enum.UserInputType.MouseButton1
		or kind == Enum.UserInputType.MouseButton2
		or kind == Enum.UserInputType.MouseButton3
	then
		return kind
	end
	return nil
end

function Keybinds.serialize(key)
	return key and { tostring(key.EnumType), key.Name } or nil
end

function Keybinds.deserialize(data)
	if not data then
		return nil
	end
	local enum = data[1] == "UserInputType" and Enum.UserInputType or Enum.KeyCode
	local ok, item = pcall(function()
		return enum[data[2] ]
	end)
	return ok and item or nil
end

function Keybinds.new()
	local self = setmetatable({ Bindings = {}, Changed = Signal.new() }, Keybinds)

	self._began = UserInputService.InputBegan:Connect(function(input, processed)
		local key = Keybinds.keyFromInput(input)
		if not key then
			return
		end

		if self._capture then
			local capture = self._capture
			self._capture = nil
			capture(key ~= Enum.KeyCode.Escape and key ~= Enum.KeyCode.Backspace and key or nil)
			return
		end

		if processed and input.UserInputType == Enum.UserInputType.Keyboard then
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end

		for _, binding in self.Bindings do
			if binding.Key == key then
				if binding.Mode == "Toggle" then
					binding:SetActive(not binding.Active)
				elseif binding.Mode == "Hold" then
					binding:SetActive(true)
				end
			end
		end
	end)

	self._ended = UserInputService.InputEnded:Connect(function(input)
		local key = Keybinds.keyFromInput(input)
		for _, binding in self.Bindings do
			if binding.Key == key and binding.Mode == "Hold" then
				binding:SetActive(false)
			end
		end
	end)

	return self
end

function Keybinds:Capture(callback)
	self._capture = callback
end

function Keybinds:Add(binding)
	self._added = (self._added or 0) + 1
	binding.Order = binding.Order or self._added
	table.insert(self.Bindings, binding)
	table.sort(self.Bindings, function(a, b)
		return a.Order < b.Order
	end)
	self.Changed:Fire()
end

function Keybinds:Remove(binding)
	local index = table.find(self.Bindings, binding)
	if index then
		table.remove(self.Bindings, index)
		self.Changed:Fire()
	end
end

function Keybinds:Destroy()
	self._began:Disconnect()
	self._ended:Disconnect()
	self.Changed:Destroy()
end

return Keybinds
end function __DARKLUA_BUNDLE_MODULES.f():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.f if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.f=v end return v.c end end do local function __modImpl()
local Text = {}

function Text.set(label, text)
	label.Text = text
	local face = label:FindFirstChild("Face")
	if face then
		face.Text = text
	end
end

return Text
end function __DARKLUA_BUNDLE_MODULES.g():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.g if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.g=v end return v.c end end do local function __modImpl()
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Overlay = {}
Overlay.__index = Overlay

local REOPEN_GUARD = 0.25

function Overlay.new(ctx, layer)
	local self = setmetatable({ Ctx = ctx, Layer = layer }, Overlay)
	local renderer = ctx.Renderer

	self.Tip = renderer:Box("Field", {
		Name = "Tooltip",
		AutomaticSize = Enum.AutomaticSize.XY,
		Visible = false,
		ZIndex = 50,
		Parent = layer,
	})
	renderer:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 7),
		PaddingRight = UDim.new(0, 7),
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 5),
		Parent = self.Tip,
	})
	self.TipLabel = renderer:Text("Text", {
		AutomaticSize = Enum.AutomaticSize.XY,
		Parent = self.Tip,
	})

	self._input = UserInputService.InputBegan:Connect(function(input)
		local kind = input.UserInputType
		local pointer = kind == Enum.UserInputType.MouseButton1
			or kind == Enum.UserInputType.MouseButton2
			or kind == Enum.UserInputType.Touch

		if pointer and self._frame and not self:Contains(self._frame, input.Position) then
			self:Close()
		end
	end)

	return self
end

function Overlay:Mouse()
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end

function Overlay:Contains(frame, point)
	local position, size = frame.AbsolutePosition, frame.AbsoluteSize
	return point.X >= position.X
		and point.X <= position.X + size.X
		and point.Y >= position.Y
		and point.Y <= position.Y + size.Y
end

function Overlay:ToLayer(point)
	return (Vector2.new(point.X, point.Y) - self.Layer.AbsolutePosition) / self.Ctx.Scale
end

function Overlay:Open(owner, frame, onClose)
	if self._closedOwner == owner and os.clock() - self._closedAt < REOPEN_GUARD then
		return false
	end

	self:Close()
	self._owner, self._frame, self._onClose = owner, frame, onClose
	frame.Visible = true
	return true
end

function Overlay:Close()
	local frame, onClose = self._frame, self._onClose
	if not frame then
		return
	end

	self._closedOwner, self._closedAt = self._owner, os.clock()
	self._owner, self._frame, self._onClose = nil, nil, nil
	frame.Visible = false
	if onClose then
		onClose()
	end
end

function Overlay:IsOpen(owner)
	return self._owner == owner
end

function Overlay:PlaceBelow(frame, anchor, offset)
	local corner = anchor.AbsolutePosition + Vector2.new(0, anchor.AbsoluteSize.Y)
	local point = self:ToLayer(corner) + (offset or Vector2.zero)
	frame.Position = UDim2.fromOffset(math.round(point.X), math.round(point.Y))
end

function Overlay:AttachTooltip(target, text)
	local connections = {}

	local function follow()
		local point = self:ToLayer(self:Mouse())
		self.Tip.Position = UDim2.fromOffset(point.X + 14, point.Y + 12)
	end

	table.insert(connections, target.MouseEnter:Connect(function()
		self._tipOwner = target
		Text.set(self.TipLabel, text)
		follow()
		self.Tip.Visible = true
	end))
	table.insert(connections, target.MouseMoved:Connect(follow))
	table.insert(connections, target.MouseLeave:Connect(function()
		if self._tipOwner == target then
			self._tipOwner = nil
			self.Tip.Visible = false
		end
	end))

	return function()
		for _, connection in connections do
			connection:Disconnect()
		end
		if self._tipOwner == target then
			self.Tip.Visible = false
		end
	end
end

function Overlay:Destroy()
	self._input:Disconnect()
end

return Overlay
end function __DARKLUA_BUNDLE_MODULES.h():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.h if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.h=v end return v.c end end do local function __modImpl()
local Renderer = {}
Renderer.__index = Renderer

function Renderer.new(theme)
	return setmetatable({ Theme = theme }, Renderer)
end

local function apply(instance, properties)
	if properties then
		for key, value in properties do
			if key ~= "Parent" then
				instance[key] = value
			end
		end
		instance.Parent = properties.Parent
	end
	return instance
end

function Renderer:Create(className, properties)
	return apply(Instance.new(className), properties)
end

function Renderer:Frame(properties)
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	return apply(frame, properties)
end

function Renderer:Fill(token, properties)
	local frame = Instance.new("Frame")
	frame.BorderSizePixel = 0
	self.Theme:Bind(frame, "BackgroundColor3", token)
	return apply(frame, properties)
end

function Renderer:Box(token, properties)
	local frame = Instance.new("Frame")
	frame.BorderSizePixel = 0
	self.Theme:Bind(frame, "BackgroundColor3", token)

	local outline = Instance.new("UIStroke")
	outline.LineJoinMode = Enum.LineJoinMode.Miter
	self.Theme:Bind(outline, "Color", "Outline")
	outline.Parent = frame

	local border = Instance.new("Frame")
	border.Name = "Border"
	border.BackgroundTransparency = 1
	border.BorderSizePixel = 0
	border.Position = UDim2.fromOffset(1, 1)
	border.Size = UDim2.new(1, -2, 1, -2)
	border.ZIndex = 0

	local stroke = Instance.new("UIStroke")
	stroke.Name = "Stroke"
	stroke.LineJoinMode = Enum.LineJoinMode.Miter
	self.Theme:Bind(stroke, "Color", "Border")
	stroke.Parent = border
	border.Parent = frame

	return apply(frame, properties)
end

local MIRRORED = {
	Text = true, TextXAlignment = true, TextYAlignment = true, TextTruncate = true,
	TextWrapped = true, LineHeight = true, RichText = true,
}

local function textLabel()
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = ""
	return label
end

function Renderer:Text(token, properties, bold)
	local label = textLabel()
	label.TextColor3 = Color3.new(0, 0, 0)
	label.TextTransparency = 0.2

	local outline = Instance.new("UIStroke")
	outline.Name = "Outline"
	outline.Color = Color3.new(0, 0, 0)
	outline.Thickness = 1.5
	outline.Transparency = 0.15
	outline.LineJoinMode = Enum.LineJoinMode.Round
	outline.Parent = label

	local face = textLabel()
	face.Name = "Face"
	face.Position = UDim2.fromOffset(0, -1)
	face.Size = UDim2.fromScale(1, 1)

	local weight = Instance.new("UIStroke")
	weight.Name = "Weight"
	weight.Thickness = 0.35
	weight.Transparency = 0.2
	weight.LineJoinMode = Enum.LineJoinMode.Round
	weight.Parent = face
	face:GetPropertyChangedSignal("TextColor3"):Connect(function()
		weight.Color = face.TextColor3
	end)

	self.Theme:BindText(label, bold)
	self.Theme:BindText(face, bold)
	self.Theme:LinkFace(label, face)
	self.Theme:Bind(label, "TextColor3", token)

	label.Changed:Connect(function(property)
		if MIRRORED[property] then
			face[property] = label[property]
		end
	end)

	apply(label, properties)
	for property in MIRRORED do
		face[property] = label[property]
	end
	weight.Color = face.TextColor3
	face.Parent = label
	return label
end

function Renderer:Input(properties)
	local box = Instance.new("TextBox")
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.ClearTextOnFocus = false
	box.TextXAlignment = Enum.TextXAlignment.Left
	box.Text = ""
	self.Theme:BindText(box)
	self.Theme:Bind(box, "TextColor3", "Text")
	self.Theme:Bind(box, "PlaceholderColor3", "TextMuted")
	self:_shadow(box)
	return apply(box, properties)
end

function Renderer:_shadow(label)
	local stroke = Instance.new("UIStroke")
	stroke.Name = "Shadow"
	stroke.Color = Color3.new(0, 0, 0)
	stroke.Transparency = 0.15
	stroke.Parent = label
end

function Renderer:Button(properties)
	local button = Instance.new("TextButton")
	button.BackgroundTransparency = 1
	button.BorderSizePixel = 0
	button.AutoButtonColor = false
	button.Text = ""
	return apply(button, properties)
end

local ARROWS = {
	Down = { { 0, 0, 7, 1 }, { 1, 1, 5, 1 }, { 2, 2, 3, 1 }, { 3, 3, 1, 1 } },
	Up = { { 3, 0, 1, 1 }, { 2, 1, 3, 1 }, { 1, 2, 5, 1 }, { 0, 3, 7, 1 } },
	Right = { { 2, 0, 1, 7 }, { 3, 1, 1, 5 }, { 4, 2, 1, 3 }, { 5, 3, 1, 1 } },
}

function Renderer:Arrow(direction, properties)
	local holder = self:Frame({ Size = UDim2.fromOffset(7, 7) })
	self:PointArrow(holder, direction)
	return apply(holder, properties)
end

function Renderer:PointArrow(holder, direction)
	holder:ClearAllChildren()
	for _, rect in ARROWS[direction] do
		self:Fill("TextDim", {
			Position = UDim2.fromOffset(rect[1], rect[2] + (direction == "Right" and 0 or 2)),
			Size = UDim2.fromOffset(rect[3], rect[4]),
			Parent = holder,
		})
	end
end

local ICONS = {
	Folder = {
		"4b473b 888478 898164 8a8265 706448 3f3317 191007 261d14 1b1507 181204",
		"7f7b6f e4e0d4 e0d8bb dfd7ba e7dbbf cfc3a7 b1a89f b4aba2 9b9587 322c1e",
		"a39e97 f7f2eb e6dfbd f1eac8 fff7c9 fff8ca fffadb fffadb faf2dd 48402b",
		"a6a19a fcf7f0 ebe4c2 f4edcb fff3c5 fff4c6 fff7d8 fff7d8 f4ecd7 49412c",
		"a6a298 fcf8ee f4eac1 fff5cc fff5ac fbe9a0 eadd98 e3d691 f6eed7 453d26",
		"a4a096 fbf7ed eee4bb e3d9b0 e1cf86 e3d188 dccf8a dccf8a e4dcc5 524a33",
		"847860 f0e4cc e6cf9c dac390 e0bf7a dfbe79 d3bd7c d3bd7c d1c2b1 3f301f",
		"5a4e36 92866e 9e8754 a7905d a68540 a68540 9d8746 9d8746 9d8e7d 3a2b1a",
	},
	Color = {
		"768196 a0abc0 91a4c2 8fa2c0 8a9faf 869bab 8997a6 8593a2 636675 303342",
		"7a8ca4 acbed6 97c3eb 96c2ea a5b9e7 a3b7e5 abb6d1 a7b2cd 808095 2d2d42",
		"798ba3 aabcd4 95c1e9 94c0e8 a2b6e4 a0b4e2 a9b4cf aeb9d4 9a9aaf 4d4d62",
		"7788a7 a6b7d6 9fbde0 9cbadd a9b7c6 a6b4c3 c7cc92 d3d89e bfbca2 77745a",
		"7182a1 aabbda 9bb9dc 9bb9dc acbac9 b1bfce dadfa5 d7dca2 aeab91 636046",
		"657994 a8bcd7 9ea6b0 aeb6c0 d9d2a4 ece5b7 e7e8a6 c7c886 7d7c6d 292819",
		"637792 9bafca 98a0aa bdc5cf f3ecbe e8e1b3 c7c886 b0b16f 6a695a 252415",
		"66738a 909db4 bebcba c9c7c5 dfc88e c8b177 a09aa1 989299 646181 272444",
		"445168 5e6b82 bbb9b7 a7a5a3 9e874d 887137 6b656c 655f66 4a4767 1e1b3b",
	},
}

function Renderer:Icon(name, properties)
	local rows = ICONS[name]
	local holder = self:Frame({ Size = UDim2.fromOffset(10, #rows) })
	for y, row in rows do
		local x = 0
		for pixel in string.gmatch(row, "%x+") do
			self:Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Color3.fromHex(pixel),
				Position = UDim2.fromOffset(x, y - 1),
				Size = UDim2.fromOffset(1, 1),
				Parent = holder,
			})
			x += 1
		end
	end
	return apply(holder, properties)
end

function Renderer:List(parent, padding, direction)
	return self:Create("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = direction or Enum.FillDirection.Vertical,
		Padding = UDim.new(0, padding or 0),
		Parent = parent,
	})
end

function Renderer:Fade(token, parent)
	local fade = self:Fill(token, {
		Name = "Fade",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 14),
		ZIndex = 5,
		Visible = false,
		Parent = parent,
	})
	self:Create("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new(1, 0),
		Parent = fade,
	})
	return fade
end

function Renderer:WatchScroll(scroll, fade)
	local function update()
		local hidden = scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y - scroll.CanvasPosition.Y
		fade.Visible = hidden > 2
	end
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(update)
	scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(update)
	scroll:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(update)
	update()
end

function Renderer:Scroll(properties)
	local scroll = Instance.new("ScrollingFrame")
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 0
	scroll.ScrollingDirection = Enum.ScrollingDirection.Y
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.CanvasSize = UDim2.new()
	return apply(scroll, properties)
end

return Renderer
end function __DARKLUA_BUNDLE_MODULES.i():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.i if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.i=v end return v.c end end do local function __modImpl()
local HttpService = game:GetService("HttpService")

local Environment = __DARKLUA_BUNDLE_MODULES.c()
local Signal = __DARKLUA_BUNDLE_MODULES.e()

local State = {}
State.__index = State

local INDEX = "_index"

local function resolveFileApi()
	local write, read = Environment.fn("writefile"), Environment.fn("readfile")
	if not write or not read then
		return nil
	end

	return {
		write = write,
		read = read,
		list = Environment.fn("listfiles"),
		exists = Environment.fn("isfile"),
		remove = Environment.fn("delfile"),
		makeFolder = Environment.fn("makefolder"),
		folderExists = Environment.fn("isfolder"),
	}
end

function State.new(folder, extension)
	local self = setmetatable({
		Folder = folder,
		Extension = extension,
		Flags = {},
		Changed = Signal.new(),
		_files = resolveFileApi(),
		_memory = {},
	}, State)

	local files = self._files
	if files and files.makeFolder then
		local path = ""
		for part in string.gmatch(folder, "[^/]+") do
			path = path == "" and part or path .. "/" .. part
			if not (files.folderExists and files.folderExists(path)) then
				files.makeFolder(path)
			end
		end
	end

	return self
end

function State:IsPersistent()
	return self._files ~= nil
end

function State:Register(flag, component)
	if self.Flags[flag] then
		error(string.format("duplicate flag %q", flag), 3)
	end
	self.Flags[flag] = component
end

function State:Unregister(flag)
	self.Flags[flag] = nil
end

function State:Export()
	local values = {}
	for flag, component in self.Flags do
		values[flag] = component:Serialize()
	end
	return values
end

function State:Import(values)
	for flag, value in values do
		local component = self.Flags[flag]
		if component then
			component:Deserialize(value)
		end
	end
end

function State:_path(name)
	return string.format("%s/%s.%s", self.Folder, name, self.Extension)
end

function State:_readFile(name)
	local files, path = self._files, self:_path(name)
	local content
	if files.exists then
		content = files.exists(path) and files.read(path) or nil
	else
		local ok, result = pcall(files.read, path)
		content = ok and result or nil
	end
	return content ~= "" and content or nil
end

function State:_index()
	local encoded = self:_readFile(INDEX)
	return encoded and HttpService:JSONDecode(encoded) or {}
end

function State:_track(name, present)
	if self._files.list or string.sub(name, 1, 1) == "_" then
		return
	end

	local names = self:_index()
	local position = table.find(names, name)
	if present and not position then
		table.insert(names, name)
	elseif not present and position then
		table.remove(names, position)
	end
	self._files.write(self:_path(INDEX), HttpService:JSONEncode(names))
end

function State:Write(name, data)
	local encoded = HttpService:JSONEncode(data)
	if self._files then
		self._files.write(self:_path(name), encoded)
		self:_track(name, true)
	else
		self._memory[name] = encoded
	end
	self.Changed:Fire()
end

function State:Read(name)
	local encoded
	if self._files then
		encoded = self:_readFile(name)
	else
		encoded = self._memory[name]
	end

	if not encoded then
		return nil
	end
	return HttpService:JSONDecode(encoded)
end

function State:Delete(name)
	local files = self._files
	if files then
		if files.remove then
			if self:_readFile(name) then
				files.remove(self:_path(name))
			end
		else
			files.write(self:_path(name), "")
		end
		self:_track(name, false)
	else
		self._memory[name] = nil
	end
	self.Changed:Fire()
end

function State:List()
	local names = {}
	local files = self._files

	if files and files.list then
		local suffix = "." .. self.Extension
		for _, path in files.list(self.Folder) do
			local file = string.match(path, "([^/\\]+)$")
			if string.sub(file, -#suffix) == suffix and string.sub(file, 1, 1) ~= "_" then
				local name = string.sub(file, 1, -#suffix - 1)
				if self:_readFile(name) then
					table.insert(names, name)
				end
			end
		end
	elseif files then
		names = self:_index()
	else
		for name in self._memory do
			if string.sub(name, 1, 1) ~= "_" then
				table.insert(names, name)
			end
		end
	end

	table.sort(names)
	return names
end

function State:Destroy()
	self.Changed:Destroy()
	table.clear(self.Flags)
end

return State
end function __DARKLUA_BUNDLE_MODULES.j():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.j if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.j=v end return v.c end end do local function __modImpl()
local RunService = game:GetService("RunService")

local Signal = __DARKLUA_BUNDLE_MODULES.e()

local Theme = {}
Theme.__index = Theme

local FONT_ROOT = "rbxasset://fonts/families/"

Theme.Fonts = {
	Arial = FONT_ROOT .. "Arimo.json",
	Roboto = FONT_ROOT .. "Roboto.json",
	["Source Sans"] = FONT_ROOT .. "SourceSansPro.json",
	Ubuntu = FONT_ROOT .. "Ubuntu.json",
	Montserrat = FONT_ROOT .. "Montserrat.json",
	["Roboto Mono"] = FONT_ROOT .. "RobotoMono.json",
	Inconsolata = FONT_ROOT .. "Inconsolata.json",
}

Theme.FontOrder = { "Arial", "Roboto", "Source Sans", "Ubuntu", "Montserrat", "Roboto Mono", "Inconsolata" }

Theme.Presets = {
	Kohaku = {
		Accent = "9c9ba6", Shimmer = "aeadba", Background = "131313", Header = "1b1b1b",
		TabInactive = "101010", Field = "111111", Inset = "090909", Button = "161616",
		Track = "0b0b0b", Border = "252525", Outline = "050505",
		Text = "e2e2e2", TextDim = "767676", TextMuted = "565656",
	},
	Snuffhax = {
		Accent = "d14d7d", Shimmer = "f07aa4", Background = "131217", Header = "1a191e",
		TabInactive = "0f0e13", Field = "100f14", Inset = "09080b", Button = "17161b",
		Track = "0b0a0d", Border = "262529", Outline = "050506",
		Text = "e2e2e2", TextDim = "707070", TextMuted = "4a4a4a",
	},
	["Tokyo Night"] = {
		Accent = "7aa2f7", Shimmer = "bb9af7", Background = "1a1b26", Header = "1f2335",
		TabInactive = "16161e", Field = "16161e", Inset = "13131a", Button = "1f2335",
		Track = "13131a", Border = "2a2e42", Outline = "0c0c12",
		Text = "c0caf5", TextDim = "565f89", TextMuted = "3b4261",
	},
	["Rose Pine"] = {
		Accent = "c4a7e7", Shimmer = "ebbcba", Background = "191724", Header = "1f1d2e",
		TabInactive = "15131f", Field = "15131f", Inset = "110f1a", Button = "1f1d2e",
		Track = "110f1a", Border = "2a2739", Outline = "0b0a12",
		Text = "e0def4", TextDim = "6e6a86", TextMuted = "44415a",
	},
	Catppuccin = {
		Accent = "cba6f7", Shimmer = "f5c2e7", Background = "1e1e2e", Header = "242438",
		TabInactive = "181825", Field = "181825", Inset = "11111b", Button = "242438",
		Track = "11111b", Border = "313244", Outline = "0b0b12",
		Text = "cdd6f4", TextDim = "6c7086", TextMuted = "45475a",
	},
	Dracula = {
		Accent = "bd93f9", Shimmer = "ff79c6", Background = "282a36", Header = "2f3241",
		TabInactive = "21222c", Field = "21222c", Inset = "191a21", Button = "2f3241",
		Track = "191a21", Border = "3b3e51", Outline = "101116",
		Text = "f8f8f2", TextDim = "6272a4", TextMuted = "44475a",
	},
	Gruvbox = {
		Accent = "fe8019", Shimmer = "fabd2f", Background = "282828", Header = "32302f",
		TabInactive = "1d2021", Field = "1d2021", Inset = "171a1a", Button = "32302f",
		Track = "171a1a", Border = "3c3836", Outline = "0f1010",
		Text = "ebdbb2", TextDim = "928374", TextMuted = "504945",
	},
	["One Dark"] = {
		Accent = "61afef", Shimmer = "c678dd", Background = "282c34", Header = "2f343e",
		TabInactive = "21252b", Field = "21252b", Inset = "1b1f24", Button = "2f343e",
		Track = "1b1f24", Border = "3a3f4b", Outline = "111317",
		Text = "abb2bf", TextDim = "5c6370", TextMuted = "414752",
	},
	Gamesense = {
		Accent = "9bc34a", Shimmer = "c6e37c", Background = "111111", Header = "171717",
		TabInactive = "0c0c0c", Field = "0f0f0f", Inset = "090909", Button = "151515",
		Track = "0a0a0a", Border = "282828", Outline = "000000",
		Text = "cdcdcd", TextDim = "6a6a6a", TextMuted = "454545",
	},
	Lavender = {
		Accent = "b9a3f0", Shimmer = "e0d4ff", Background = "1b1a2b", Header = "222136",
		TabInactive = "161524", Field = "161524", Inset = "110f1d", Button = "222136",
		Track = "110f1d", Border = "2f2d47", Outline = "0b0a14",
		Text = "e4e0f7", TextDim = "7a7699", TextMuted = "4b4866",
	},
}

Theme.PresetOrder = {
	"Kohaku", "Snuffhax", "Tokyo Night", "Rose Pine", "Catppuccin",
	"Dracula", "Gruvbox", "One Dark", "Gamesense", "Lavender",
}

Theme.Tokens = {
	"Accent", "Shimmer", "Background", "Header", "TabInactive", "Field", "Inset",
	"Button", "Track", "Border", "Outline", "Text", "TextDim", "TextMuted",
	"Popup", "Hud",
}

local FILL_OPACITY = 0.6

local TEXT_SCALE = 1.08

function Theme.new()
	local self = setmetatable({
		Name = "Kohaku",
		Colors = {},
		FontName = "Arial",
		FontSize = 13,
		ShimmerSpeed = 2.5,
		GlowSize = 8,
		Changed = Signal.new(),
		_colors = {},
		_texts = {},
		_gradients = {},
		_glows = {},
		_faces = {},
	}, Theme)

	self:Apply("Kohaku")

	self._shimmer = RunService.Heartbeat:Connect(function()
		local offset = Vector2.new(math.sin(os.clock() * self.ShimmerSpeed * 0.5) * 0.5, 0)
		for gradient in self._gradients do
			gradient.Offset = offset
		end
	end)

	return self
end

local function track(registry, instance, value)
	if registry[instance] == nil then
		instance.Destroying:Once(function()
			registry[instance] = nil
		end)
	end
	registry[instance] = value
end

function Theme:LinkFace(label, face)
	track(self._faces, label, face)
end

function Theme:Paint(instance, color)
	instance = self._faces[instance] or instance
	local properties = self._colors[instance]
	if properties then
		properties.TextColor3 = nil
	end
	instance.TextColor3 = color
end

function Theme:Bind(instance, property, token)
	if property == "TextColor3" then
		instance = self._faces[instance] or instance
	end

	local properties = self._colors[instance]
	if not properties then
		properties = {}
		track(self._colors, instance, properties)
	end

	properties[property] = token
	instance[property] = self.Colors[token]
	return instance
end

function Theme:BindText(label, bold)
	track(self._texts, label, bold or false)
	label.FontFace = self:GetFont(bold)
	label.TextSize = math.round(self.FontSize * TEXT_SCALE)
	return label
end

function Theme:GetFont(bold)
	return Font.new(Theme.Fonts[self.FontName], bold and Enum.FontWeight.SemiBold or Enum.FontWeight.Regular)
end

function Theme:_accentSequence()
	local colors = self.Colors
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, colors.Accent),
		ColorSequenceKeypoint.new(0.5, colors.Shimmer),
		ColorSequenceKeypoint.new(1, colors.Accent),
	})
end

function Theme:BindAccent(frame, glow)
	frame.BackgroundColor3 = Color3.new(1, 1, 1)
	frame.BackgroundTransparency = 1 - FILL_OPACITY

	local gradient = Instance.new("UIGradient")
	gradient.Color = self:_accentSequence()
	gradient.Parent = frame
	track(self._gradients, gradient, true)

	if glow then
		local stroke = Instance.new("UIStroke")
		stroke.Transparency = 0.9
		stroke.Thickness = self.GlowSize / 4
		stroke.Color = self.Colors.Accent
		stroke.Parent = frame
		track(self._glows, stroke, true)
	end

	return frame
end

Theme.FillTransparency = 1 - FILL_OPACITY

function Theme:Set(token, color)
	self.Colors[token] = color

	for instance, properties in self._colors do
		for property, bound in properties do
			if bound == token then
				instance[property] = color
			end
		end
	end

	if token == "Accent" or token == "Shimmer" then
		local sequence = self:_accentSequence()
		for gradient in self._gradients do
			gradient.Color = sequence
		end
		for stroke in self._glows do
			stroke.Color = self.Colors.Accent
		end
	end

	self.Changed:Fire(token, color)
end

function Theme:Apply(name)
	local preset = Theme.Presets[name]
	if not preset then
		error(string.format("unknown theme %q", tostring(name)), 2)
	end

	self.Name = name
	for _, token in Theme.Tokens do
		self.Colors[token] = Color3.fromHex(preset[token] or preset.Background)
	end
	for _, token in Theme.Tokens do
		self:Set(token, self.Colors[token])
	end
end

function Theme:SetFont(name, size)
	if name then
		if not Theme.Fonts[name] then
			error(string.format("unknown font %q", tostring(name)), 2)
		end
		self.FontName = name
	end
	self.FontSize = size or self.FontSize

	for label, bold in self._texts do
		label.FontFace = self:GetFont(bold)
		label.TextSize = math.round(self.FontSize * TEXT_SCALE)
	end
end

function Theme:SetGlowSize(size)
	self.GlowSize = size
	for stroke in self._glows do
		stroke.Thickness = size / 4
	end
end

function Theme:Export()
	local colors = {}
	for _, token in Theme.Tokens do
		colors[token] = self.Colors[token]:ToHex()
	end
	return { Colors = colors, ShimmerSpeed = self.ShimmerSpeed, GlowSize = self.GlowSize }
end

function Theme:Import(data)
	for token, value in data.Colors do
		if table.find(Theme.Tokens, token) then
			self:Set(token, Color3.fromHex(value))
		end
	end
	self.ShimmerSpeed = data.ShimmerSpeed or self.ShimmerSpeed
	self:SetGlowSize(data.GlowSize or self.GlowSize)
end

function Theme:Destroy()
	self._shimmer:Disconnect()
	self.Changed:Destroy()
end

return Theme
end function __DARKLUA_BUNDLE_MODULES.k():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.k if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.k=v end return v.c end end do local function __modImpl()
local UserInputService = game:GetService("UserInputService")

local Dragger = {}

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function toPoint(input)
	return Vector2.new(input.Position.X, input.Position.Y)
end

function Dragger.track(target, onPoint, onEnd)
	return target.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end

		local touch = input.UserInputType == Enum.UserInputType.Touch
		local point = toPoint(input)
		onPoint(point, true)

		local moved, ended
		moved = UserInputService.InputChanged:Connect(function(change)
			local follows = if touch then change == input else change.UserInputType == Enum.UserInputType.MouseMovement
			if follows then
				point = toPoint(change)
				onPoint(point, false)
			end
		end)
		ended = UserInputService.InputEnded:Connect(function(release)
			local finished = if touch then release == input else release.UserInputType == Enum.UserInputType.MouseButton1
			if finished then
				moved:Disconnect()
				ended:Disconnect()
				if onEnd then
					onEnd(point)
				end
			end
		end)
	end)
end

function Dragger.attach(ctx, handle, onBegin, onDelta, onEnd)
	local origin
	return Dragger.track(handle, function(point, began)
		if began then
			origin = point
			onBegin()
		else
			onDelta((point - origin) / ctx.Scale)
		end
	end, function(point)
		if onEnd then
			onEnd((point - origin) / ctx.Scale)
		end
	end)
end

function Dragger.makeDraggable(ctx, frame, handle)
	local start
	return Dragger.attach(ctx, handle or frame, function()
		start = frame.Position
	end, function(delta)
		frame.Position = UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
	end)
end

return Dragger
end function __DARKLUA_BUNDLE_MODULES.l():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.l if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.l=v end return v.c end end do local function __modImpl()
local Maid = {}
Maid.__index = Maid

function Maid.new()
	return setmetatable({ _items = {} }, Maid)
end

function Maid:Give(item)
	table.insert(self._items, item)
	return item
end

function Maid:Clean()
	local items = self._items
	self._items = {}

	for index = #items, 1, -1 do
		local item = items[index]
		local kind = typeof(item)

		if kind == "RBXScriptConnection" then
			item:Disconnect()
		elseif kind == "Instance" then
			item:Destroy()
		elseif kind == "function" then
			item()
		elseif kind == "table" then
			if item.Destroy then
				item:Destroy()
			elseif item.Disconnect then
				item:Disconnect()
			end
		end
	end
end

Maid.Destroy = Maid.Clean

return Maid
end function __DARKLUA_BUNDLE_MODULES.m():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.m if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.m=v end return v.c end end do local function __modImpl()
local Container = {}
Container.__index = Container

Container.Kinds = {
	"Toggle", "Slider", "Dropdown", "List", "Button", "Input",
	"Keybind", "ColorPicker", "Label", "Folder", "Table", "Split",
}

function Container.new(ctx, holder)
	return setmetatable({ Ctx = ctx, Holder = holder, Components = {}, _order = 0 }, Container)
end

function Container:NextOrder()
	self._order += 1
	return self._order
end

function Container:Add(kind, options)
	local class = self.Ctx.Components[kind]
	if not class then
		error(string.format("unknown component %q", tostring(kind)), 2)
	end

	options = options or {}
	if options.Flag and self.Ctx.State.Flags[options.Flag] then
		error(string.format("duplicate flag %q", options.Flag), 3)
	end

	local component = class.new(self.Ctx, self, options)
	table.insert(self.Components, component)
	if self.OnAdded then
		self:OnAdded(component)
	end
	return component
end

for _, kind in Container.Kinds do
	Container["Add" .. kind] = function(self, options)
		return self:Add(kind, options)
	end
end

function Container:AddRangeSlider(options)
	options.Range = true
	return self:Add("Slider", options)
end

function Container:AddButtonRow(buttons)
	return self:Add("Button", { Buttons = buttons })
end

function Container:Destroy()
	for _, component in self.Components do
		component:Destroy()
	end
	table.clear(self.Components)
end

return Container
end function __DARKLUA_BUNDLE_MODULES.n():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.n if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.n=v end return v.c end end do local function __modImpl()
local TabBar = {}
TabBar.__index = TabBar

function TabBar.new(ctx, parent, height, onSelect)
	local self = setmetatable({ Ctx = ctx, Tabs = {}, Height = height, _onSelect = onSelect }, TabBar)

	self.Frame = ctx.Renderer:Frame({
		Name = "TabBar",
		Size = UDim2.new(1, 0, 0, height),
		Parent = parent,
	})
	ctx.Renderer:List(self.Frame, 0, Enum.FillDirection.Horizontal)

	return self
end

function TabBar:Add(name)
	local ctx = self.Ctx
	local renderer = ctx.Renderer
	local index = #self.Tabs + 1
	local underlineY = math.floor(self.Height / 2) + (self.Height >= 30 and 9 or 8)

	local cell = renderer:Frame({ LayoutOrder = index, Parent = self.Frame })
	local back = renderer:Fill("TabInactive", { Size = UDim2.fromScale(1, 1), Parent = cell })
	renderer:Fill("Border", {
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, 1),
		Parent = back,
	})
	renderer:Fill("Border", {
		Size = UDim2.new(0, 1, 1, 0),
		Visible = index > 1,
		ZIndex = 2,
		Parent = cell,
	})

	local label = renderer:Text("TextDim", {
		Position = UDim2.fromOffset(0, 1),
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		Text = name,
		ZIndex = 2,
		Parent = cell,
	})
	local underline = renderer:Fill("Accent", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, underlineY),
		Size = UDim2.fromOffset(0, 2),
		ZIndex = 2,
		Parent = cell,
	})
	local button = renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = cell })

	local tab = { Name = name, Cell = cell, Back = back, Label = label, Underline = underline }
	table.insert(self.Tabs, tab)

	button.MouseButton1Click:Connect(function()
		self:Select(name)
	end)
	label:GetPropertyChangedSignal("TextBounds"):Connect(function()
		if self.Selected == name then
			underline.Size = UDim2.fromOffset(label.TextBounds.X / ctx.Scale, 2)
		end
	end)

	for _, other in self.Tabs do
		other.Cell.Size = UDim2.new(1 / #self.Tabs, 0, 1, 0)
	end
	if not self.Selected then
		self:Select(name)
	end

	return tab
end

function TabBar:Select(name)
	if self.Selected == name then
		return
	end
	self.Selected = name

	local ctx = self.Ctx
	for _, tab in self.Tabs do
		local active = tab.Name == name
		tab.Back.Visible = not active
		ctx.Theme:Bind(tab.Label, "TextColor3", active and "Text" or "TextDim")
		ctx.Animator:Tween(tab.Underline, {
			Size = UDim2.fromOffset(active and tab.Label.TextBounds.X / ctx.Scale or 0, 2),
		}, 0.6)
	end

	self._onSelect(name)
end

return TabBar
end function __DARKLUA_BUNDLE_MODULES.o():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.o if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.o=v end return v.c end end do local function __modImpl()
local Container = __DARKLUA_BUNDLE_MODULES.n()
local Signal = __DARKLUA_BUNDLE_MODULES.e()
local TabBar = __DARKLUA_BUNDLE_MODULES.o()

local Section = setmetatable({}, { __index = Container })
Section.__index = Section

local PADDING = 8
local BOTTOM = 6
local TITLE_TOP = 31
local TABS_TOP = 31

function Section.new(ctx, parent, options)
	local renderer = ctx.Renderer
	local self = setmetatable(Container.new(ctx, nil), Section)

	self.Fill = options.Fill == true
	self._inset = options.Inset == true
	self.ContentChanged = Signal.new()
	self.Pages = {}
	self.Frame = renderer:Box("Background", {
		Name = options.Title or "Section",
		ClipsDescendants = true,
		Parent = parent,
	})

	if options.Tabs then
		self._top = TABS_TOP
		self.Tabs = TabBar.new(ctx, self.Frame, 26, function(name)
			self:_show(name)
		end)
		for _, name in options.Tabs do
			self:_addPage(name)
			self.Tabs:Add(name)
		end
	else
		self._top = TITLE_TOP
		local title = renderer:Text("Text", {
			Position = UDim2.fromOffset(PADDING, 7),
			Size = UDim2.fromOffset(0, 16),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = options.Title or "",
			Parent = self.Frame,
		})
		local underline = renderer:Fill("Accent", {
			Position = UDim2.fromOffset(PADDING, 25),
			Size = UDim2.fromOffset(0, 2),
			Parent = self.Frame,
		})
		local function fit()
			underline.Size = UDim2.fromOffset(title.TextBounds.X / ctx.Scale, 2)
		end
		title:GetPropertyChangedSignal("TextBounds"):Connect(fit)
		fit()

		local page = self:_addPage("Main")
		self.Holder = page.Holder
		self.Components = page.Components
		self:_show("Main")
	end

	return self
end

function Section:_addPage(name)
	local renderer = self.Ctx.Renderer
	local scroll = renderer:Scroll({
		Name = name,
		Position = UDim2.fromOffset(PADDING, self._top),
		Size = UDim2.new(1, -PADDING * 2, 1, -self._top - BOTTOM),
		Visible = false,
		ZIndex = 2,
		Parent = self.Frame,
	})
	local layout = renderer:List(scroll)

	if self._inset then
		renderer:Box("Inset", {
			Position = UDim2.fromOffset(PADDING, self._top + 2),
			Size = UDim2.new(1, -PADDING * 2, 1, -self._top - BOTTOM - 5),
			Parent = self.Frame,
		})
		scroll.Position = UDim2.fromOffset(PADDING + 6, self._top + 5)
		scroll.Size = UDim2.new(1, -PADDING * 2 - 12, 1, -self._top - BOTTOM - 11)
	end
	local page = Container.new(self.Ctx, scroll)
	page.Layout = layout
	self.Pages[name] = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		if self.Active == name then
			self.ContentChanged:Fire()
		end
	end)

	if not self._fade then
		self._fade = renderer:Fade("Background", self.Frame)
		self._fade.Position = UDim2.new(0, 1, 1, -1)
		self._fade.Size = UDim2.new(1, -2, 0, 14)
	end
	local function updateFade()
		if self.Active == name then
			local hidden = scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y - scroll.CanvasPosition.Y
			self._fade.Visible = hidden > 2
		end
	end
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(updateFade)
	scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateFade)
	scroll:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateFade)

	return page
end

function Section:_show(name)
	self.Active = name
	for pageName, page in self.Pages do
		page.Holder.Visible = pageName == name
	end
	self.ContentChanged:Fire()
end

function Section:GetTab(name)
	local page = self.Pages[name]
	if not page or not self.Tabs then
		error(string.format("section has no tab %q", tostring(name)), 2)
	end
	return page
end

function Section:NaturalHeight()
	local content = self.Pages[self.Active].Layout.AbsoluteContentSize.Y / self.Ctx.Scale
	return self._top + content + BOTTOM
end

function Section:Destroy()
	for _, page in self.Pages do
		page:Destroy()
	end
	self.ContentChanged:Destroy()
	self.Frame:Destroy()
end

return Section
end function __DARKLUA_BUNDLE_MODULES.p():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.p if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.p=v end return v.c end end do local function __modImpl()
local Section = __DARKLUA_BUNDLE_MODULES.p()

local Tab = {}
Tab.__index = Tab

local GAP = 9

function Tab.new(ctx, window, name)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Name = name, Sections = { Left = {}, Right = {}, Full = {} } }, Tab)

	self.Page = renderer:Frame({
		Name = name,
		Position = UDim2.fromOffset(GAP, 30 + GAP),
		Size = UDim2.new(1, -GAP * 2, 1, -30 - GAP * 2),
		Visible = false,
		Parent = window.PageBox,
	})
	self.Columns = {
		Left = renderer:Frame({ Size = UDim2.new(0.5, -4, 1, 0), Parent = self.Page }),
		Right = renderer:Frame({
			Position = UDim2.new(0.5, 5, 0, 0),
			Size = UDim2.new(0.5, -5, 1, 0),
			Parent = self.Page,
		}),
		Full = renderer:Frame({ Size = UDim2.fromScale(1, 1), Parent = self.Page }),
	}

	self.Page:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:Layout()
	end)

	return self
end

function Tab:AddSection(options)
	options = options or {}
	local side = options.Side or "Left"
	if not self.Columns[side] then
		error(string.format("unknown section side %q", tostring(side)), 2)
	end

	local section = Section.new(self.Ctx, self.Columns[side], options)
	table.insert(self.Sections[side], section)
	section.ContentChanged:Connect(function()
		self:Layout()
	end)
	self:Layout()
	return section
end

function Tab:AddTabbedSection(options)
	if not options or not options.Tabs then
		error("AddTabbedSection requires a Tabs list", 2)
	end
	return self:AddSection(options)
end

function Tab:Layout()
	if self._queued then
		return
	end
	self._queued = true

	task.defer(function()
		self._queued = false
		for side, sections in self.Sections do
			local available = self.Columns[side].AbsoluteSize.Y / self.Ctx.Scale
			local y = 0
			for _, section in sections do
				local remaining = math.max(available - y, 0)
				local height = section.Fill and remaining or math.min(section:NaturalHeight(), remaining)
				section.Frame.Position = UDim2.fromOffset(0, y)
				section.Frame.Size = UDim2.new(1, 0, 0, height)
				y += height + GAP
			end
		end
	end)
end

function Tab:Destroy()
	for _, sections in self.Sections do
		for _, section in sections do
			section:Destroy()
		end
	end
	self.Page:Destroy()
end

return Tab
end function __DARKLUA_BUNDLE_MODULES.q():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.q if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.q=v end return v.c end end do local function __modImpl()
local Players = game:GetService("Players")

local Dragger = __DARKLUA_BUNDLE_MODULES.l()
local Maid = __DARKLUA_BUNDLE_MODULES.m()
local Tab = __DARKLUA_BUNDLE_MODULES.q()
local TabBar = __DARKLUA_BUNDLE_MODULES.o()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Window = {}
Window.__index = Window

local HEADER = 26
local MIN_SIZE = Vector2.new(440, 320)

function Window.new(ctx, options)
	local renderer = ctx.Renderer
	local size = options.Size or UDim2.fromOffset(600, 640)
	local self = setmetatable({
		Ctx = ctx,
		Options = options,
		Maid = Maid.new(),
		Tabs = {},
		Visible = true,
		AnimateTitle = options.AnimateTitle ~= false,
		TitleSpeed = 4,
		OptimisedDragging = false,
		OptimisedResizing = false,
	}, Window)

	self.Frame = renderer:Box("Background", {
		Name = "Window",
		Position = options.Position or UDim2.new(0.5, -size.X.Offset / 2, 0.5, -size.Y.Offset / 2),
		Size = size,
		Parent = ctx.Layers.Windows,
	})
	self.Maid:Give(self.Frame)
	self._home = self.Frame.Position
	renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = self.Frame })

	self:_buildHeader()
	self:_buildFooter()

	self.PageBox = renderer:Box("Background", {
		Name = "Pages",
		Position = UDim2.fromOffset(9, 35),
		Size = UDim2.new(1, -18, 1, -71),
		ClipsDescendants = true,
		Parent = self.Frame,
	})
	self:_buildPattern()

	self.Curtain = renderer:Fill("Background", {
		Name = "Curtain",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -1, 0, 31),
		Size = UDim2.new(0, 0, 1, -32),
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = self.PageBox,
	})

	self.TabBar = TabBar.new(ctx, self.PageBox, 30, function(name)
		for _, tab in self.Tabs do
			tab.Page.Visible = tab.Name == name
		end
		self:_reveal()
	end)
	self.TabBar.Frame.ZIndex = 5

	self:_buildGrips()
	return self
end

function Window:_buildHeader()
	local ctx, options = self.Ctx, self.Options
	local renderer = ctx.Renderer

	local header = renderer:Fill("Header", {
		Name = "Header",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 0, HEADER),
		Parent = self.Frame,
	})
	renderer:Fill("Outline", {
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		Parent = header,
	})

	local left = renderer:Frame({
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = header,
	})
	local list = renderer:List(left, 0, Enum.FillDirection.Horizontal)
	list.VerticalAlignment = Enum.VerticalAlignment.Center

	self._letters = {}
	local title = options.Title or "Window"
	for index = 1, #title do
		local cell = renderer:Frame({
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			LayoutOrder = index,
			Parent = left,
		})
		self._letters[index] = renderer:Text("Text", {
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = string.sub(title, index, index),
			Parent = cell,
		}, true)
	end

	self.Subtitle = renderer:Text("TextMuted", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.Subtitle and ("  /  " .. options.Subtitle) or "",
		LayoutOrder = #title + 1,
		Parent = left,
	})
	self.Build = renderer:Text("TextMuted", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -9, 0, 0),
		Size = UDim2.new(0, 200, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = options.Build or "",
		Parent = header,
	})

	self.Maid:Give(ctx.Animator:Step(function()
		local now = os.clock()
		for index, letter in self._letters do
			local lift = self.AnimateTitle and math.sin(now * self.TitleSpeed - index * 0.7) * 2 or 0
			letter.Position = UDim2.fromOffset(0, math.round(lift))
		end
	end))

	self:_bindDrag(header)
end

function Window:_buildFooter()
	local options = self.Options
	local renderer = self.Ctx.Renderer

	local footer = renderer:Fill("Header", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 1, 1, -1),
		Size = UDim2.new(1, -2, 0, HEADER),
		Parent = self.Frame,
	})
	renderer:Fill("Outline", {
		Position = UDim2.fromOffset(0, -1),
		Size = UDim2.new(1, 0, 0, 1),
		Parent = footer,
	})

	local left = renderer:Frame({
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = footer,
	})
	renderer:List(left, 4, Enum.FillDirection.Horizontal)
	renderer:Text("TextDim", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.Greeting or "Welcome Back,",
		LayoutOrder = 1,
		Parent = left,
	})
	self.UserLabel = renderer:Text("Accent", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.User or Players.LocalPlayer.Name,
		LayoutOrder = 2,
		Parent = left,
	}, true)

	self.ConfigLabel = renderer:Text("TextMuted", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -9, 0, 0),
		Size = UDim2.new(0, 300, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = footer,
	})
	self:SetConfigName(options.Config or "Default")
end

function Window:_buildPattern()
	local renderer = self.Ctx.Renderer
	local group = renderer:Create("CanvasGroup", {
		Name = "Pattern",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		GroupTransparency = 0.3,
		ZIndex = 0,
		Parent = self.PageBox,
	})

	local span = 2400
	for offset = -span / 2, span / 2, 5 do
		local line = renderer:Fill("TabInactive", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, offset, 0.5, 0),
			Size = UDim2.fromOffset(2, span),
			Rotation = 45,
			Parent = group,
		})
		line.Name = "Stripe"
	end
	self.Pattern = group
end

function Window:_ghost()
	local ghost = self.Ctx.Renderer:Frame({
		Position = self.Frame.Position,
		Size = self.Frame.Size,
		ZIndex = 10,
		Parent = self.Frame.Parent,
	})
	local stroke = self.Ctx.Renderer:Create("UIStroke", { LineJoinMode = Enum.LineJoinMode.Miter, Parent = ghost })
	self.Ctx.Theme:Bind(stroke, "Color", "Accent")
	return ghost
end

function Window:_bindDrag(handle)
	local start, ghost

	local function target(delta)
		return UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
	end

	self.Maid:Give(Dragger.attach(self.Ctx, handle, function()
		start = self.Frame.Position
		ghost = self.OptimisedDragging and self:_ghost() or nil
	end, function(delta)
		(ghost or self.Frame).Position = target(delta)
	end, function(delta)
		if ghost then
			ghost:Destroy()
			ghost = nil
		end
		self.Frame.Position = target(delta)
	end))
end

function Window:_buildGrips()
	local grip = self.Ctx.Renderer:Button({
		Name = "ResizeGrip",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(12, 12),
		ZIndex = 8,
		Parent = self.Frame,
	})

	local start, ghost
	local function target(delta)
		return UDim2.fromOffset(
			math.max(start.X.Offset + delta.X, MIN_SIZE.X),
			math.max(start.Y.Offset + delta.Y, MIN_SIZE.Y)
		)
	end

	self.Maid:Give(Dragger.attach(self.Ctx, grip, function()
		start = self.Frame.Size
		ghost = self.OptimisedResizing and self:_ghost() or nil
	end, function(delta)
		(ghost or self.Frame).Size = target(delta)
	end, function(delta)
		if ghost then
			ghost:Destroy()
			ghost = nil
		end
		self.Frame.Size = target(delta)
	end))
end

function Window:_reveal()
	local curtain = self.Curtain
	curtain.Size = UDim2.new(1, -2, 1, -32)
	curtain.BackgroundTransparency = 0
	self.Ctx.Animator:Tween(curtain, {
		Size = UDim2.new(0, 0, 1, -32),
		BackgroundTransparency = 1,
	})
end

function Window:AddTab(name)
	local tab = Tab.new(self.Ctx, self, name)
	table.insert(self.Tabs, tab)
	self.TabBar:Add(name)
	return tab
end

function Window:SelectTab(name)
	self.TabBar:Select(name)
end

function Window:SetVisible(visible)
	self.Visible = visible
	self.Frame.Visible = visible
	if not visible then
		self.Ctx.Overlay:Close()
	end
end

function Window:SetConfigName(name)
	Text.set(self.ConfigLabel, "Config: " .. name)
end

function Window:ResetPosition()
	self.Frame.Position = self._home
end

function Window:Destroy()
	for _, tab in self.Tabs do
		tab:Destroy()
	end
	self.Maid:Clean()

	local windows = self.Ctx.Windows
	local index = table.find(windows, self)
	if index then
		table.remove(windows, index)
	end
end

return Window
end function __DARKLUA_BUNDLE_MODULES.r():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.r if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.r=v end return v.c end end do local function __modImpl()
local Color = {}

function Color.toHex(color, alpha)
	return string.format(
		"#%02X%02X%02X%02X",
		math.round(color.R * 255),
		math.round(color.G * 255),
		math.round(color.B * 255),
		math.round((alpha or 1) * 255)
	)
end

function Color.fromHex(text)
	local digits = string.gsub(text, "[^%x]", "")
	if #digits ~= 6 and #digits ~= 8 then
		return nil
	end

	local color = Color3.fromRGB(
		tonumber(string.sub(digits, 1, 2), 16),
		tonumber(string.sub(digits, 3, 4), 16),
		tonumber(string.sub(digits, 5, 6), 16)
	)
	local alpha = #digits == 8 and tonumber(string.sub(digits, 7, 8), 16) / 255 or 1

	return color, alpha
end

function Color.toRgbaText(color, alpha)
	return string.format(
		"%d, %d, %d, %d",
		math.round(color.R * 255),
		math.round(color.G * 255),
		math.round(color.B * 255),
		math.round((alpha or 1) * 255)
	)
end

function Color.fromRgbaText(text)
	local channels = {}
	for value in string.gmatch(text, "%d+") do
		table.insert(channels, math.clamp(tonumber(value), 0, 255))
	end
	if #channels < 3 then
		return nil
	end

	return Color3.fromRGB(channels[1], channels[2], channels[3]), (channels[4] or 255) / 255
end

return Color
end function __DARKLUA_BUNDLE_MODULES.s():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.s if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.s=v end return v.c end end do local function __modImpl()
local Color = __DARKLUA_BUNDLE_MODULES.s()
local Container = __DARKLUA_BUNDLE_MODULES.n()
local Dragger = __DARKLUA_BUNDLE_MODULES.l()
local TabBar = __DARKLUA_BUNDLE_MODULES.o()

local ColorPopup = {}
ColorPopup.__index = ColorPopup

local WIDTH = 200
local PAD = 9
local SQUARE = 145
local BAR = 15
local TOP = 36

local HUE_SEQUENCE = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
	ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
	ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
	ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
	ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
	ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
	ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
})

function ColorPopup.new(ctx)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, _hue = 0, _saturation = 0, _value = 1, _alpha = 1, _editing = "Color" }, ColorPopup)

	self.Frame = renderer:Box("Popup", {
		Name = "ColorPopup",
		Size = UDim2.fromOffset(WIDTH, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Visible = false,
		ZIndex = 10,
		Parent = ctx.Layers.Popups,
	})
	renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = self.Frame })

	self.Pages = {}
	self.Tabs = TabBar.new(ctx, self.Frame, 27, function(name)
		for pageName, page in self.Pages do
			page.Visible = pageName == name
		end
	end)

	self:_buildPalette()
	self:_buildAnimate()
	self.Tabs:Add("Palette")
	self.Tabs:Add("Animate")

	return self
end

function ColorPopup:_drag(target, onMove)
	local button = self.Ctx.Renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 6, Parent = target })
	Dragger.track(button, function(point)
		local position, size = target.AbsolutePosition, target.AbsoluteSize
		onMove(
			math.clamp((point.X - position.X) / size.X, 0, 1),
			math.clamp((point.Y - position.Y) / size.Y, 0, 1)
		)
	end)
end

function ColorPopup:_field(parent, y, onCommit)
	local renderer = self.Ctx.Renderer
	local box = renderer:Box("Field", {
		Position = UDim2.fromOffset(PAD, y),
		Size = UDim2.new(1, -PAD - 3, 0, 20),
		Parent = parent,
	})
	local input = renderer:Input({
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		Parent = box,
	})
	input.FocusLost:Connect(function()
		onCommit(input.Text)
		self:_refresh()
	end)
	return input
end

function ColorPopup:_buildPalette()
	local renderer = self.Ctx.Renderer
	local page = renderer:Frame({ Size = UDim2.new(1, 0, 0, 244), Parent = self.Frame })
	self.Pages.Palette = page

	self.Square = renderer:Create("Frame", {
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(PAD, TOP),
		Size = UDim2.fromOffset(SQUARE, SQUARE),
		Parent = page,
	})
	local white = renderer:Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = UDim2.fromScale(1, 1),
		Parent = self.Square,
	})
	renderer:Create("UIGradient", { Transparency = NumberSequence.new(0, 1), Parent = white })
	local black = renderer:Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		Parent = self.Square,
	})
	renderer:Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0), Parent = black })

	self.Cursor = renderer:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(3, 3),
		ZIndex = 4,
		Parent = self.Square,
	})
	renderer:Create("UIStroke", { Color = Color3.new(0, 0, 0), Parent = self.Cursor })

	local hueX = PAD + SQUARE + 7
	self.HueBar = renderer:Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Position = UDim2.fromOffset(hueX, TOP),
		Size = UDim2.fromOffset(BAR, SQUARE),
		Parent = page,
	})
	renderer:Create("UIGradient", { Rotation = 90, Color = HUE_SEQUENCE, Parent = self.HueBar })
	self.HueMarker = self:_marker(self.HueBar)

	local alphaX = hueX + BAR + 5
	self.AlphaBar = renderer:Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(235, 235, 235),
		ClipsDescendants = true,
		Position = UDim2.fromOffset(alphaX, TOP),
		Size = UDim2.fromOffset(BAR, SQUARE),
		Parent = page,
	})
	for rowIndex = 0, math.ceil(SQUARE / 5) - 1 do
		for column = 0, 2 do
			if (rowIndex + column) % 2 == 1 then
				renderer:Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Color3.fromRGB(170, 170, 170),
					Position = UDim2.fromOffset(column * 5, rowIndex * 5),
					Size = UDim2.fromOffset(5, 5),
					Parent = self.AlphaBar,
				})
			end
		end
	end
	self.AlphaTint = renderer:Create("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		Parent = self.AlphaBar,
	})
	renderer:Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = self.AlphaTint })
	self.AlphaMarker = self:_marker(self.AlphaBar)

	for _, frame in { self.Square, self.HueBar, self.AlphaBar } do
		local outline = renderer:Create("UIStroke", { LineJoinMode = Enum.LineJoinMode.Miter, Parent = frame })
		self.Ctx.Theme:Bind(outline, "Color", "Outline")
	end

	self:_drag(self.Square, function(x, y)
		self._saturation, self._value = x, 1 - y
		self:_commit()
	end)
	self:_drag(self.HueBar, function(_, y)
		self._hue = y
		self:_commit()
	end)
	self:_drag(self.AlphaBar, function(_, y)
		self._alpha = 1 - y
		self:_commit()
	end)

	self.RgbaField = self:_field(page, TOP + SQUARE + 7, function(text)
		local color, alpha = Color.fromRgbaText(text)
		if color then
			self:_load(color, alpha)
			self:_commit()
		end
	end)
	self.HexField = self:_field(page, TOP + SQUARE + 34, function(text)
		local color, alpha = Color.fromHex(text)
		if color then
			self:_load(color, alpha)
			self:_commit()
		end
	end)
end

function ColorPopup:_marker(parent)
	local marker = self.Ctx.Renderer:Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 2),
		ZIndex = 5,
		Parent = parent,
	})
	self.Ctx.Renderer:Create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.4, Parent = marker })
	return marker
end

function ColorPopup:_swatchRow(container, text, key)
	local renderer = self.Ctx.Renderer
	local label = container:AddLabel({ Text = text, Color = "Text" })
	label.Label.Size = UDim2.new(1, 0, 0, 19)
	label.Label.AutomaticSize = Enum.AutomaticSize.None
	label.Label.TextYAlignment = Enum.TextYAlignment.Center
	label.Label:FindFirstChildOfClass("UIPadding"):Destroy()

	local swatch = renderer:Create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(1, 0, 0, 4),
		Size = UDim2.fromOffset(24, 11),
		Parent = label.Root,
	})
	local button = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = swatch })
	button.MouseButton1Click:Connect(function()
		self._editing = key
		self:_load(self._target[key], key == "Color" and self._target.Alpha or 1)
		self:_refresh()
		self.Tabs:Select("Palette")
	end)

	return label, swatch
end

function ColorPopup:_buildAnimate()
	local ctx = self.Ctx
	local page = ctx.Renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Visible = false,
		Parent = self.Frame,
	})
	self.Pages.Animate = page

	local holder = ctx.Renderer:Frame({
		Position = UDim2.fromOffset(PAD, 31),
		Size = UDim2.new(1, -PAD - 5, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = page,
	})
	ctx.Renderer:List(holder)
	ctx.Renderer:Create("UIPadding", { PaddingBottom = UDim.new(0, 6), Parent = holder })
	local container = Container.new(ctx, holder)

	self.ModeDropdown = container:AddDropdown({
		Text = "Mode",
		Options = ctx.Components.ColorPicker.Modes,
		Default = "Static",
		Callback = function(mode)
			self:_applyAnimation(mode)
		end,
	})

	self.PrimaryRow, self.PrimarySwatch = self:_swatchRow(container, "Primary", "Color")
	self.SecondaryRow, self.SecondarySwatch = self:_swatchRow(container, "Secondary", "Secondary")
	self.SpeedSlider = container:AddSlider({
		Text = "Speed",
		Min = 0.1,
		Max = 5,
		Step = 0.1,
		Default = 1,
		Suffix = "x",
		Callback = function()
			self:_applyAnimation(self.ModeDropdown.Value)
		end,
	})
end

function ColorPopup:_applyAnimation(mode)
	local animated = mode ~= "Static"
	self.PrimaryRow:SetVisible(animated)
	self.SecondaryRow:SetVisible(animated)
	self.SpeedSlider:SetVisible(animated)

	if self._target then
		self._target:SetAnimation(mode, self._target.Secondary, self.SpeedSlider.Value)
	end
end

function ColorPopup:_load(color, alpha)
	local hue, saturation, value = color:ToHSV()
	if saturation > 0 and value > 0 then
		self._hue = hue
	end
	self._saturation, self._value, self._alpha = saturation, value, alpha or 1
end

function ColorPopup:_current()
	return Color3.fromHSV(self._hue, self._saturation, self._value)
end

function ColorPopup:_refresh()
	local color = self:_current()
	self.Square.BackgroundColor3 = Color3.fromHSV(self._hue, 1, 1)
	self.Cursor.Position = UDim2.fromScale(self._saturation, 1 - self._value)
	self.HueMarker.Position = UDim2.fromScale(0, self._hue)
	self.AlphaMarker.Position = UDim2.fromScale(0, 1 - self._alpha)
	self.AlphaTint.BackgroundColor3 = color
	self.RgbaField.Text = Color.toRgbaText(color, self._alpha)
	self.HexField.Text = Color.toHex(color, self._alpha)

	if self._target then
		self.PrimarySwatch.BackgroundColor3 = self._target.Color
		self.SecondarySwatch.BackgroundColor3 = self._target.Secondary
	end
end

function ColorPopup:_commit()
	local target = self._target
	if self._editing == "Secondary" then
		target.Secondary = self:_current()
	else
		target:Set(self:_current(), self._alpha)
	end
	self:_refresh()
end

function ColorPopup:Show(picker)
	local overlay = self.Ctx.Overlay
	overlay:PlaceBelow(self.Frame, picker.Swatch, Vector2.new(0, 5))
	if not overlay:Open(picker, self.Frame) then
		return
	end

	self._target = picker
	self._editing = "Color"
	self:_load(picker.Color, picker.Alpha)
	self.ModeDropdown:Set(picker.Mode, true)
	self.SpeedSlider:Set(picker.Speed, true)
	self.PrimaryRow:SetVisible(picker.Mode ~= "Static")
	self.SecondaryRow:SetVisible(picker.Mode ~= "Static")
	self.SpeedSlider:SetVisible(picker.Mode ~= "Static")
	self.Tabs:Select("Palette")
	self:_refresh()
end

return ColorPopup
end function __DARKLUA_BUNDLE_MODULES.t():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.t if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.t=v end return v.c end end do local function __modImpl()
local Dragger = __DARKLUA_BUNDLE_MODULES.l()
local Keybinds = __DARKLUA_BUNDLE_MODULES.f()

local KeybindList = {}
KeybindList.__index = KeybindList

local HOME = UDim2.fromOffset(250, 284)
local ROW = 21
local TOP = 31
local MIN_WIDTH = 178

function KeybindList.new(ctx)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, ActiveOnly = false, _rows = {} }, KeybindList)

	self.Frame = renderer:Box("Hud", {
		Name = "KeybindList",
		Position = HOME,
		Size = UDim2.fromOffset(MIN_WIDTH, TOP + 4),
		Parent = ctx.Layers.Hud,
	})
	local title = renderer:Text("Text", {
		Position = UDim2.fromOffset(7, 6),
		Size = UDim2.fromOffset(0, 16),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = "Keybinds",
		Parent = self.Frame,
	})
	local underline = renderer:Fill("Accent", {
		Position = UDim2.fromOffset(7, 26),
		Size = UDim2.fromOffset(55, 2),
		Parent = self.Frame,
	})
	title:GetPropertyChangedSignal("TextBounds"):Connect(function()
		underline.Size = UDim2.fromOffset(title.TextBounds.X / ctx.Scale, 2)
	end)

	self.Holder = renderer:Frame({
		Position = UDim2.fromOffset(0, TOP),
		Size = UDim2.new(1, 0, 1, -TOP),
		Parent = self.Frame,
	})

	self._changed = ctx.Keybinds.Changed:Connect(function()
		self:Refresh()
	end)
	self._drag = Dragger.makeDraggable(ctx, self.Frame)
	self:Refresh()

	return self
end

function KeybindList:Refresh()
	if self._queued then
		return
	end
	self._queued = true

	task.defer(function()
		self._queued = false
		if not self.Frame.Parent then
			return
		end
		self:_rebuild()
	end)
end

function KeybindList:_rebuild()
	local ctx = self.Ctx
	local renderer = ctx.Renderer
	self.Holder:ClearAllChildren()

	local count, entries = 0, {}
	for _, binding in ctx.Keybinds.Bindings do
		if binding.Key and (binding.Active or not self.ActiveOnly) then
			local token = binding.Active and "Text" or "TextMuted"
			local row = renderer:Frame({
				Position = UDim2.fromOffset(0, count * ROW),
				Size = UDim2.new(1, 0, 0, ROW),
				Parent = self.Holder,
			})
			local name = renderer:Text(token, {
				Position = UDim2.fromOffset(7, 0),
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Text = binding.Name,
				Parent = row,
			})
			local key = renderer:Text(token, {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -8, 0, 0),
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Text = Keybinds.keyName(binding.Key),
				Parent = row,
			})
			local mode = renderer:Text(binding.Active and "TextDim" or "TextMuted", {
				AnchorPoint = Vector2.new(1, 0),
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Text = binding.Mode,
				Parent = row,
			})
			local function place()
				mode.Position = UDim2.new(1, -13 - key.TextBounds.X / ctx.Scale, 0, 0)
			end
			key:GetPropertyChangedSignal("TextBounds"):Connect(place)
			place()

			table.insert(entries, { name, mode, key })
			count += 1
		end
	end

	local function fit()
		local width = MIN_WIDTH
		for _, labels in entries do
			local needed = (labels[1].TextBounds.X + labels[2].TextBounds.X + labels[3].TextBounds.X) / ctx.Scale
			width = math.max(width, needed + 44)
		end
		self.Frame.Size = UDim2.fromOffset(math.ceil(width), TOP + count * ROW + 4)
	end
	fit()
	task.delay(0.05, function()
		if self.Frame.Parent then
			fit()
		end
	end)
end

function KeybindList:SetActiveOnly(activeOnly)
	self.ActiveOnly = activeOnly
	self:Refresh()
end

function KeybindList:SetVisible(visible)
	self.Frame.Visible = visible
end

function KeybindList:ResetPosition()
	self.Frame.Position = HOME
end

function KeybindList:Destroy()
	self._changed:Disconnect()
	self._drag:Disconnect()
	self.Frame:Destroy()
end

return KeybindList
end function __DARKLUA_BUNDLE_MODULES.u():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.u if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.u=v end return v.c end end do local function __modImpl()
local Notifications = {}
Notifications.__index = Notifications

local GAP = 7
local SINGLE = 29
local DOUBLE = 48

function Notifications.new(ctx)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Enabled = true, _order = 0 }, Notifications)

	self.Holder = renderer:Frame({
		Name = "Notifications",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 8, 1, -8),
		Size = UDim2.new(0, 400, 1, -16),
		Parent = ctx.Layers.Notifications,
	})
	local list = renderer:List(self.Holder, 0)
	list.VerticalAlignment = Enum.VerticalAlignment.Bottom

	return self
end

function Notifications:Push(options)
	if not self.Enabled then
		return
	end

	local ctx = self.Ctx
	local renderer, animator = ctx.Renderer, ctx.Animator
	local height = options.Text and DOUBLE or SINGLE
	self._order += 1

	local slot = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = self._order,
		Parent = self.Holder,
	})
	local card = renderer:Box("Hud", {
		Position = UDim2.new(-1, 0, 0, 0),
		Size = UDim2.fromOffset(0, height),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = slot,
	})

	local function line(token, text, y)
		local label = renderer:Text(token, {
			Position = UDim2.fromOffset(0, y),
			Size = UDim2.fromOffset(0, 19),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = text,
			Parent = card,
		})
		renderer:Create("UIPadding", {
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 9),
			Parent = label,
		})
	end
	line("Text", options.Title or "", 5)
	if options.Text then
		line("TextDim", options.Text, 24)
	end

	animator:Tween(slot, { Size = UDim2.new(1, 0, 0, height + GAP) })
	animator:Tween(card, { Position = UDim2.new(0, 0, 0, 0) })

	task.delay(options.Duration or 4, function()
		if not slot.Parent then
			return
		end
		animator:Tween(card, { Position = UDim2.new(-1, 0, 0, 0) })
		local collapse = animator:Tween(slot, { Size = UDim2.new(1, 0, 0, 0) })
		collapse.Completed:Once(function()
			slot:Destroy()
		end)
	end)
end

function Notifications:Destroy()
	self.Holder:Destroy()
end

return Notifications
end function __DARKLUA_BUNDLE_MODULES.v():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.v if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.v=v end return v.c end end do local function __modImpl()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Dragger = __DARKLUA_BUNDLE_MODULES.l()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Watermark = {}
Watermark.__index = Watermark

local HOME = UDim2.fromOffset(214, 118)

local function readPing()
	return math.round(Players.LocalPlayer:GetNetworkPing() * 1000)
end

function Watermark.new(ctx, title, user)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx }, Watermark)

	self.Frame = renderer:Box("Hud", {
		Name = "Watermark",
		Position = HOME,
		Size = UDim2.fromOffset(0, 28),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = ctx.Layers.Hud,
	})
	local row = renderer:Frame({
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = self.Frame,
	})
	renderer:List(row, 6, Enum.FillDirection.Horizontal)
	renderer:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 9),
		Parent = row,
	})

	renderer:Text("Text", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = title,
		LayoutOrder = 1,
		Parent = row,
	}, true)
	self.Details = renderer:Text("TextDim", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 2,
		Parent = row,
	})

	local frames, elapsed = 0, 0
	local function render(fps)
		Text.set(self.Details, string.format("/  %s  /  %d fps  /  %d ms", user, fps, readPing()))
	end
	render(60)

	self._step = RunService.Heartbeat:Connect(function(delta)
		frames += 1
		elapsed += delta
		if elapsed >= 0.5 then
			render(math.round(frames / elapsed))
			frames, elapsed = 0, 0
		end
	end)
	self._drag = Dragger.makeDraggable(ctx, self.Frame)

	return self
end

function Watermark:SetVisible(visible)
	self.Frame.Visible = visible
end

function Watermark:ResetPosition()
	self.Frame.Position = HOME
end

function Watermark:Destroy()
	self._step:Disconnect()
	self._drag:Disconnect()
	self.Frame:Destroy()
end

return Watermark
end function __DARKLUA_BUNDLE_MODULES.w():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.w if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.w=v end return v.c end end do local function __modImpl()
local Theme = __DARKLUA_BUNDLE_MODULES.k()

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
end function __DARKLUA_BUNDLE_MODULES.x():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.x if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.x=v end return v.c end end do local function __modImpl()
local Maid = __DARKLUA_BUNDLE_MODULES.m()
local Signal = __DARKLUA_BUNDLE_MODULES.e()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local BaseComponent = {}
BaseComponent.__index = BaseComponent

BaseComponent.RowHeight = 19

function BaseComponent.new(ctx, container, options)
	local self = setmetatable({
		Ctx = ctx,
		Container = container,
		Options = options,
		Maid = Maid.new(),
		Changed = Signal.new(),
		_rows = 0,
	}, BaseComponent)

	local renderer = ctx.Renderer
	self.Root = renderer:Frame({
		Name = options.Text or "Component",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = container:NextOrder(),
		Parent = container.Holder,
	})
	self.Body = renderer:Frame({
		Name = "Body",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = self.Root,
	})
	renderer:List(self.Body)
	self.Maid:Give(self.Root)

	return self
end

function BaseComponent:Row(height)
	self._rows += 1
	return self.Ctx.Renderer:Frame({
		Size = UDim2.new(1, 0, 0, height),
		LayoutOrder = self._rows,
		Parent = self.Body,
	})
end

function BaseComponent:Header(inset)
	local renderer, options = self.Ctx.Renderer, self.Options
	local row = self:Row(BaseComponent.RowHeight)

	local left = renderer:Frame({
		Position = UDim2.fromOffset(inset or 0, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = row,
	})
	renderer:List(left, 6, Enum.FillDirection.Horizontal)

	self.Label = renderer:Text("Text", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.Text or "",
		LayoutOrder = 1,
		Parent = left,
	})

	if options.Tooltip then
		renderer:Text("TextMuted", {
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = "(?)",
			LayoutOrder = 2,
			Parent = left,
		})
		self.Maid:Give(self.Ctx.Overlay:AttachTooltip(row, options.Tooltip))
	end

	self.Addons = renderer:Frame({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		ZIndex = 3,
		Parent = row,
	})
	local list = renderer:List(self.Addons, 8, Enum.FillDirection.Horizontal)
	list.HorizontalAlignment = Enum.HorizontalAlignment.Right
	list.VerticalAlignment = Enum.VerticalAlignment.Center

	self.HeaderRow = row
	return row
end

function BaseComponent:Register()
	local flag = self.Options.Flag
	if flag then
		self.Ctx.State:Register(flag, self)
		self.Maid:Give(function()
			self.Ctx.State:Unregister(flag)
		end)
	end
end

function BaseComponent:Emit(...)
	self.Changed:Fire(...)
	if self.Options.Callback then
		task.spawn(self.Options.Callback, ...)
	end
end

function BaseComponent:OnChanged(handler)
	return self.Changed:Connect(handler)
end

function BaseComponent:SetVisible(visible)
	self.Root.Visible = visible
end

function BaseComponent:SetText(text)
	self.Options.Text = text
	if self.Label then
		Text.set(self.Label, text)
	end
end

function BaseComponent:AddKeybind(options)
	options = options or {}
	options.Text = options.Text or self.Options.Text
	return self.Ctx.Components.Keybind.attach(self, options)
end

function BaseComponent:AddColorPicker(options)
	return self.Ctx.Components.ColorPicker.attach(self, options or {})
end

function BaseComponent:Serialize()
	return self.Value
end

function BaseComponent:Deserialize(value)
	self:Set(value)
end

function BaseComponent:Destroy()
	self.Maid:Clean()
	self.Changed:Destroy()
end

return BaseComponent
end function __DARKLUA_BUNDLE_MODULES.y():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.y if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.y=v end return v.c end end do local function __modImpl()
local Container = __DARKLUA_BUNDLE_MODULES.n()

local Group = setmetatable({}, { __index = Container })
Group.__index = Group

local INDENT = 17

function Group.new(ctx, owner, expanded)
	local renderer = ctx.Renderer

	local clip = renderer:Frame({
		Name = "Group",
		Size = UDim2.new(1, 0, 0, 0),
		ClipsDescendants = true,
		LayoutOrder = 1000,
		Parent = owner.Body,
	})
	local holder = renderer:Frame({
		Position = UDim2.fromOffset(INDENT, 0),
		Size = UDim2.new(1, -INDENT, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = clip,
	})

	local self = setmetatable(Container.new(ctx, holder), Group)
	self.Clip = clip
	self.Layout = renderer:List(holder)
	self.Rail = renderer:Fill("Border", {
		Position = UDim2.fromOffset(5, 0),
		Size = UDim2.fromOffset(1, 0),
		Parent = clip,
	})
	self.Expanded = expanded ~= false

	self.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		self:_resize(false)
	end)
	self:_resize(false)

	return self
end

function Group:OnAdded(component)
	self.Ctx.Renderer:Fill("Border", {
		Name = "Tick",
		Position = UDim2.fromOffset(5 - INDENT, 9),
		Size = UDim2.fromOffset(7, 1),
		Parent = component.Root,
	})
end

function Group:_resize(animated)
	local content = self.Layout.AbsoluteContentSize.Y / self.Ctx.Scale
	local height = self.Expanded and content or 0

	if self._tween then
		self._tween:Cancel()
		self._tween = nil
	end

	self.Rail.Size = UDim2.fromOffset(1, math.max(content - 9, 0))
	local goal = UDim2.new(1, 0, 0, height)
	if animated then
		self._tween = self.Ctx.Animator:Tween(self.Clip, { Size = goal })
	else
		self.Clip.Size = goal
	end
end

function Group:SetExpanded(expanded)
	if self.Expanded ~= expanded then
		self.Expanded = expanded
		self:_resize(true)
		if self.OnExpanded then
			self.OnExpanded(expanded)
		end
	end
end

return Group
end function __DARKLUA_BUNDLE_MODULES.z():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.z if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.z=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Group = __DARKLUA_BUNDLE_MODULES.z()

local Toggle = setmetatable({}, { __index = BaseComponent })
Toggle.__index = Toggle

function Toggle.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Toggle)
	local renderer = ctx.Renderer

	local row = self:Header(19)
	self.Box = renderer:Box("Field", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.fromOffset(12, 12),
		Parent = row,
	})
	self.Fill = ctx.Theme:BindAccent(
		renderer:Frame({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(0, 0),
			Parent = self.Box,
		}),
		true
	)
	self.Fill.BackgroundTransparency = 1
	self.Glow = self.Fill:FindFirstChildOfClass("UIStroke")
	self.Glow.Enabled = false

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = row })
	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		self:Set(not self.Value)
	end))

	self:Register()
	self.Value = false
	ctx.Theme:Bind(self.Label, "TextColor3", "TextDim")
	if options.Default then
		self:Set(true, true)
	end

	return self
end

function Toggle:Set(value, silent)
	value = value == true
	if self.Value == value then
		return
	end

	local ctx = self.Ctx
	self.Value = value
	self.Glow.Enabled = value
	ctx.Animator:Tween(self.Fill, {
		BackgroundTransparency = value and ctx.Theme.FillTransparency or 1,
		Size = value and UDim2.fromScale(1, 1) or UDim2.fromScale(0, 0),
	}, 0.6)
	ctx.Theme:Bind(self.Label, "TextColor3", value and "Text" or "TextDim")

	if not silent then
		self:Emit(value)
	end
end

function Toggle:AddGroup(options)
	if self.Group then
		return self.Group
	end

	local renderer = self.Ctx.Renderer
	local group = Group.new(self.Ctx, self, not options or options.Expanded)
	local button = renderer:Button({ Size = UDim2.fromOffset(7, 19), LayoutOrder = 100, Parent = self.Addons })
	local arrow = renderer:Arrow(group.Expanded and "Down" or "Right", {
		Position = UDim2.fromOffset(0, 6),
		Parent = button,
	})

	group.OnExpanded = function(expanded)
		renderer:PointArrow(arrow, expanded and "Down" or "Right")
	end
	self.Maid:Give(button.MouseButton1Click:Connect(function()
		group:SetExpanded(not group.Expanded)
	end))
	self.Maid:Give(group)

	self.Group = group
	return group
end

return Toggle
end function __DARKLUA_BUNDLE_MODULES.A():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.A if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.A=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Dragger = __DARKLUA_BUNDLE_MODULES.l()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Slider = setmetatable({}, { __index = BaseComponent })
Slider.__index = Slider

local function decimalsOf(step)
	local text = string.format("%.6f", step)
	text = string.gsub(text, "0+$", "")
	local fraction = string.match(text, "%.(%d*)$")
	return fraction and #fraction or 0
end

function Slider.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Slider)
	local renderer = ctx.Renderer

	self.Min = options.Min or 0
	self.Max = options.Max or 100
	self.Step = options.Step or 1
	self.Range = options.Range == true
	self._decimals = decimalsOf(self.Step)
	self._handle = 2

	local header = self:Header(0)
	local plus = renderer:Button({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(7, 19),
		Parent = header,
	})
	renderer:Fill("TextDim", { Position = UDim2.fromOffset(1, 9), Size = UDim2.fromOffset(5, 1), Parent = plus })
	renderer:Fill("TextDim", { Position = UDim2.fromOffset(3, 7), Size = UDim2.fromOffset(1, 5), Parent = plus })

	local minus = renderer:Button({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -11, 0, 0),
		Size = UDim2.fromOffset(7, 19),
		Parent = header,
	})
	renderer:Fill("TextDim", { Position = UDim2.fromOffset(1, 9), Size = UDim2.fromOffset(5, 1), Parent = minus })

	renderer:Text("TextMuted", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -27, 0, 0),
		Size = UDim2.new(0, 60, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = tostring(self.Step),
		Parent = header,
	})

	local row = self:Row(19)
	self.Bar = renderer:Box("Track", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.new(1, 0, 0, 12),
		Parent = row,
	})
	local inner = renderer:Frame({
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		Parent = self.Bar,
	})
	self.Fill = ctx.Theme:BindAccent(renderer:Frame({ Size = UDim2.fromScale(0, 1), Parent = inner }))
	self.ValueLabel = renderer:Text("Text", {
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = 3,
		Parent = self.Bar,
	})

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 4, Parent = self.Bar })
	self.Maid:Give(Dragger.track(hit, function(point, began)
		self:_dragTo(point.X, began)
	end))
	self.Maid:Give(plus.MouseButton1Click:Connect(function()
		self:_nudge(self.Step)
	end))
	self.Maid:Give(minus.MouseButton1Click:Connect(function()
		self:_nudge(-self.Step)
	end))

	self:Register()
	self:Set(options.Default or (self.Range and { self.Min, self.Max } or self.Min), true)

	return self
end

function Slider:_snap(value)
	local steps = math.round((value - self.Min) / self.Step)
	return math.clamp(self.Min + steps * self.Step, self.Min, self.Max)
end

function Slider:_format(value)
	local options = self.Options
	if options.Special and options.Special[value] then
		return options.Special[value]
	end
	if options.Format then
		return options.Format(value)
	end
	return string.format("%." .. self._decimals .. "f", value) .. (options.Suffix or "")
end

function Slider:_ratio(value)
	return (value - self.Min) / (self.Max - self.Min)
end

function Slider:_render(animated)
	local low, high
	if self.Range then
		low, high = self._value[1], self._value[2]
		Text.set(self.ValueLabel, self:_format(low) .. " - " .. self:_format(high))
	else
		low, high = self.Min, self._value
		Text.set(self.ValueLabel, self:_format(high))
	end

	local goal = {
		Position = UDim2.fromScale(self:_ratio(low), 0),
		Size = UDim2.fromScale(self:_ratio(high) - self:_ratio(low), 1),
	}
	if animated then
		self.Ctx.Animator:Tween(self.Fill, goal, 0.35)
	else
		self.Fill.Position, self.Fill.Size = goal.Position, goal.Size
	end
end

function Slider:Set(value, silent)
	local changed
	if self.Range then
		local low, high = self:_snap(value[1]), self:_snap(value[2])
		if low > high then
			low, high = high, low
		end
		changed = not self._value or self._value[1] ~= low or self._value[2] ~= high
		self._value = { low, high }
		self.Value = { low, high }
	else
		local snapped = self:_snap(value)
		changed = self._value ~= snapped
		self._value = snapped
		self.Value = snapped
	end

	if changed then
		self:_render(not silent)
		if not silent then
			self:Emit(self.Value)
		end
	end
end

function Slider:_nudge(delta)
	if self.Range then
		local value = table.clone(self._value)
		value[self._handle] += delta
		self:Set(value)
	else
		self:Set(self._value + delta)
	end
end

function Slider:_valueAt(x)
	local ratio = math.clamp((x - self.Bar.AbsolutePosition.X) / self.Bar.AbsoluteSize.X, 0, 1)
	return self.Min + ratio * (self.Max - self.Min)
end

function Slider:_dragTo(x, began)
	local value = self:_valueAt(x)
	if not self.Range then
		self:Set(value)
		return
	end

	if began then
		local low, high = self._value[1], self._value[2]
		self._handle = math.abs(value - low) < math.abs(value - high) and 1 or 2
	end

	local range = table.clone(self._value)
	range[self._handle] = value
	if range[1] > range[2] then
		range[self._handle] = range[3 - self._handle]
	end
	self:Set(range)
end

return Slider
end function __DARKLUA_BUNDLE_MODULES.B():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.B if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.B=v end return v.c end end do local function __modImpl()
local OptionList = {}
OptionList.__index = OptionList

OptionList.RowHeight = 17

function OptionList.new(ctx, parent, onPick)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Rows = {}, Selected = {}, _onPick = onPick }, OptionList)

	self.Scroll = renderer:Scroll({
		Position = UDim2.fromOffset(1, 2),
		Size = UDim2.new(1, -2, 1, -4),
		Parent = parent,
	})
	renderer:List(self.Scroll)
	renderer:WatchScroll(self.Scroll, renderer:Fade("Inset", parent))

	return self
end

function OptionList:SetOptions(options)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	for _, row in self.Rows do
		row.Button:Destroy()
	end
	table.clear(self.Rows)

	for index, name in options do
		local button = renderer:Button({
			Size = UDim2.new(1, 0, 0, OptionList.RowHeight),
			LayoutOrder = index,
			BackgroundTransparency = 1,
			Parent = self.Scroll,
		})
		ctx.Theme:Bind(button, "BackgroundColor3", "Button")
		local label = renderer:Text("TextDim", {
			Position = UDim2.fromOffset(5, 0),
			Size = UDim2.new(1, -10, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = name,
			Parent = button,
		})

		button.MouseEnter:Connect(function()
			ctx.Animator:Tween(button, { BackgroundTransparency = 0 }, 0.4)
		end)
		button.MouseLeave:Connect(function()
			ctx.Animator:Tween(button, { BackgroundTransparency = 1 }, 0.4)
		end)
		button.MouseButton1Click:Connect(function()
			self._onPick(name)
		end)

		table.insert(self.Rows, { Name = name, Button = button, Label = label })
	end

	self:SetSelected(self.Selected)
end

function OptionList:SetSelected(selected)
	self.Selected = selected
	for _, row in self.Rows do
		self.Ctx.Theme:Bind(row.Label, "TextColor3", selected[row.Name] and "Text" or "TextDim")
	end
end

function OptionList:Filter(query)
	query = string.lower(query)
	local visible = 0
	for _, row in self.Rows do
		local match = query == "" or string.find(string.lower(row.Name), query, 1, true) ~= nil
		row.Button.Visible = match
		if match then
			visible += 1
		end
	end
	return visible
end

return OptionList
end function __DARKLUA_BUNDLE_MODULES.C():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.C if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.C=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local OptionList = __DARKLUA_BUNDLE_MODULES.C()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Dropdown = setmetatable({}, { __index = BaseComponent })
Dropdown.__index = Dropdown

local SEARCH_HEIGHT = 21

function Dropdown.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Dropdown)
	local renderer = ctx.Renderer

	self.Multi = options.Multi == true
	self.MaxVisible = options.MaxVisible or 6
	self.Open = false
	self._selected = {}
	self._options = {}

	local top = 3
	if options.Text then
		self:Header(0)
		top = 1
	end

	local row = self:Row(top + 20)
	self.Box = renderer:Box("Field", {
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 0, 20),
		Parent = row,
	})
	self.ValueLabel = renderer:Text("Text", {
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -24, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = self.Box,
	})
	self.Arrow = renderer:Arrow("Down", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 6),
		Parent = self.Box,
	})

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = self.Box })
	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		self:SetOpen(not self.Open)
	end))

	self.Clip = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		ClipsDescendants = true,
		LayoutOrder = 500,
		Parent = self.Body,
	})
	self.Panel = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 1),
		Size = UDim2.new(1, 0, 0, 0),
		Parent = self.Clip,
	})

	local listHolder = self.Panel
	if options.Search then
		self.Search = renderer:Input({
			Position = UDim2.fromOffset(6, 1),
			Size = UDim2.new(1, -12, 0, SEARCH_HEIGHT - 2),
			PlaceholderText = "Search",
			Parent = self.Panel,
		})
		renderer:Fill("Border", {
			Position = UDim2.fromOffset(1, SEARCH_HEIGHT - 1),
			Size = UDim2.new(1, -2, 0, 1),
			Parent = self.Panel,
		})
		listHolder = renderer:Frame({
			Position = UDim2.fromOffset(0, SEARCH_HEIGHT),
			Size = UDim2.new(1, 0, 1, -SEARCH_HEIGHT),
			Parent = self.Panel,
		})
		self.Maid:Give(self.Search:GetPropertyChangedSignal("Text"):Connect(function()
			self:_resize(true)
		end))
	end

	self.List = OptionList.new(ctx, listHolder, function(name)
		self:_pick(name)
	end)

	self.Maid:Give(self.Clip:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_reveal()
	end))

	renderer:Frame({ Size = UDim2.new(1, 0, 0, 4), LayoutOrder = 600, Parent = self.Body })

	self:Register()
	self:SetOptions(options.Options or {}, true)
	if options.Default ~= nil then
		self:Set(options.Default, true)
	else
		self:_render()
	end

	return self
end

function Dropdown:_render()
	local names = {}
	for _, name in self._options do
		if self._selected[name] then
			table.insert(names, name)
		end
	end

	local empty = #names == 0
	Text.set(self.ValueLabel, empty and (self.Options.Placeholder or "None") or table.concat(names, ", "))
	self.Ctx.Theme:Bind(self.ValueLabel, "TextColor3", empty and "TextDim" or "Text")
	self.List:SetSelected(self._selected)

	if self.Multi then
		self.Value = names
	else
		self.Value = names[1]
	end
end

function Dropdown:_resize(animated)
	local visible = self.List:Filter(self.Search and self.Search.Text or "")
	local rows = math.min(visible, self.MaxVisible)
	local panel = rows * OptionList.RowHeight + 3 + (self.Search and SEARCH_HEIGHT or 0)

	self.Panel.Size = UDim2.new(1, 0, 0, panel)
	local goal = { Size = UDim2.new(1, 0, 0, self.Open and panel + 1 or 0) }
	if animated then
		self.Ctx.Animator:Tween(self.Clip, goal)
	else
		self.Clip.Size = goal.Size
	end
end

function Dropdown:_reveal()
	local scroll = self.Open and self.Root:FindFirstAncestorWhichIsA("ScrollingFrame")
	if not scroll then
		return
	end

	local bottom = self.Clip.AbsolutePosition.Y + self.Clip.AbsoluteSize.Y
	local overflow = bottom - (scroll.AbsolutePosition.Y + scroll.AbsoluteWindowSize.Y)
	if overflow > 0 then
		scroll.CanvasPosition += Vector2.new(0, overflow)
	end
end

function Dropdown:SetOpen(open)
	if self.Open == open then
		return
	end
	self.Open = open
	self.Ctx.Renderer:PointArrow(self.Arrow, open and "Up" or "Down")
	if open and self.Search then
		self.Search.Text = ""
	end
	self:_resize(true)
end

function Dropdown:_pick(name)
	if self.Multi then
		local selected = table.clone(self._selected)
		selected[name] = not selected[name] or nil
		self._selected = selected
	else
		if self._selected[name] and self.Options.AllowNone then
			self._selected = {}
		else
			self._selected = { [name] = true }
		end
		self:SetOpen(false)
	end

	self:_render()
	self:Emit(self.Value)
end

function Dropdown:SetOptions(options, silent)
	self._options = table.clone(options)
	for name in self._selected do
		if not table.find(options, name) then
			self._selected[name] = nil
		end
	end

	self.List:SetOptions(options)
	self:_resize(false)
	self:_render()
	if not silent then
		self:Emit(self.Value)
	end
end

function Dropdown:Set(value, silent)
	local selected = {}
	if typeof(value) == "table" then
		for _, name in value do
			selected[name] = true
		end
	elseif value ~= nil then
		selected[value] = true
	end

	self._selected = selected
	self:_render()
	if not silent then
		self:Emit(self.Value)
	end
end

return Dropdown
end function __DARKLUA_BUNDLE_MODULES.D():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.D if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.D=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local OptionList = __DARKLUA_BUNDLE_MODULES.C()

local List = setmetatable({}, { __index = BaseComponent })
List.__index = List

function List.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), List)
	local renderer = ctx.Renderer

	if options.Text then
		self:Header(0)
	end

	if options.Search then
		local row = self:Row(25)
		local field = renderer:Box("Field", {
			Position = UDim2.fromOffset(0, 3),
			Size = UDim2.new(1, 0, 0, 20),
			Parent = row,
		})
		self.Search = renderer:Input({
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 1, 0),
			PlaceholderText = options.Placeholder or "Search",
			Parent = field,
		})
		self.Maid:Give(self.Search:GetPropertyChangedSignal("Text"):Connect(function()
			self.List:Filter(self.Search.Text)
		end))
	end

	local rows = options.Rows or 4
	local height = options.Height or rows * OptionList.RowHeight + 6
	local row = self:Row(height + 7)
	self.Box = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.new(1, 0, 0, height),
		Parent = row,
	})

	self.List = OptionList.new(ctx, self.Box, function(name)
		self:Set(name)
	end)

	self:Register()
	self:SetOptions(options.Options or {})
	if options.Default then
		self:Set(options.Default, true)
	end

	return self
end

function List:SetOptions(options)
	self.List:SetOptions(options)
	if self.Value and not table.find(options, self.Value) then
		self.Value = nil
		self.List:SetSelected({})
	end
	if self.Search then
		self.List:Filter(self.Search.Text)
	end
end

function List:Set(value, silent)
	self.Value = value
	self.List:SetSelected(value and { [value] = true } or {})
	if not silent then
		self:Emit(value)
	end
end

return List
end function __DARKLUA_BUNDLE_MODULES.E():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.E if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.E=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Button = setmetatable({}, { __index = BaseComponent })
Button.__index = Button

local GAP = 7
local CONFIRM_WINDOW = 2

function Button.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Button)
	local entries = options.Buttons or { options }
	local row = self:Row(27)

	self.Buttons = {}
	for index, entry in entries do
		table.insert(self.Buttons, self:_build(row, entry, index, #entries))
	end

	return self
end

function Button:_build(row, entry, index, count)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	local box = renderer:Box("Button", {
		Position = UDim2.new((index - 1) / count, (index - 1) * GAP / count, 0, 3),
		Size = UDim2.new(1 / count, -GAP * (count - 1) / count, 0, 20),
		ClipsDescendants = true,
		Parent = row,
	})
	local ripple = renderer:Fill("Accent", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 1),
		Size = UDim2.new(0, 0, 1, -2),
		BackgroundTransparency = 1,
		Parent = box,
	})
	local label = renderer:Text("Text", {
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		Text = entry.Text or "Button",
		ZIndex = 2,
		Parent = box,
	})
	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = box })

	local state = { Box = box, Label = label, Text = entry.Text or "Button", ArmedAt = 0 }

	local function press()
		ripple.Size = UDim2.new(0, 0, 1, -2)
		ripple.BackgroundTransparency = 0.7
		ctx.Theme:Bind(label, "TextColor3", "TextDim")

		local grow = ctx.Animator:Tween(ripple, { Size = UDim2.new(1, -2, 1, -2) }, 2.2)
		grow.Completed:Once(function(playback)
			if playback == Enum.PlaybackState.Completed then
				ctx.Animator:Tween(ripple, { BackgroundTransparency = 1 }, 0.6)
				ctx.Theme:Bind(label, "TextColor3", "Text")
			end
		end)
	end

	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		press()

		if entry.Confirm and os.clock() - state.ArmedAt > CONFIRM_WINDOW then
			state.ArmedAt = os.clock()
			Text.set(label, "Confirm?")
			task.delay(CONFIRM_WINDOW, function()
				if label.Parent and label.Text == "Confirm?" then
					Text.set(label, state.Text)
				end
			end)
			return
		end

		state.ArmedAt = 0
		Text.set(label, state.Text)
		if entry.Callback then
			task.spawn(entry.Callback)
		end
		self.Changed:Fire(index)
	end))

	return state
end

function Button:SetText(text, index)
	local state = self.Buttons[index or 1]
	state.Text = text
	Text.set(state.Label, text)
end

return Button
end function __DARKLUA_BUNDLE_MODULES.F():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.F if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.F=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()

local Input = setmetatable({}, { __index = BaseComponent })
Input.__index = Input

function Input.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Input)
	local renderer = ctx.Renderer

	local top = 3
	if options.Text then
		self:Header(0)
		top = 1
	end

	local row = self:Row(top + 24)
	self.Box = renderer:Box("Field", {
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 0, 20),
		Parent = row,
	})
	self.TextBox = renderer:Input({
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		PlaceholderText = options.Placeholder or "",
		ClearTextOnFocus = options.ClearOnFocus == true,
		Parent = self.Box,
	})

	local stroke = self.Box.Border.Stroke
	self.Maid:Give(self.TextBox.Focused:Connect(function()
		ctx.Theme:Bind(stroke, "Color", "TextDim")
	end))
	self.Maid:Give(self.TextBox.FocusLost:Connect(function(enterPressed)
		ctx.Theme:Bind(stroke, "Color", "Border")
		self:_commit(self.TextBox.Text, enterPressed)
	end))

	if options.Numeric then
		self.Maid:Give(self.TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			local text = self.TextBox.Text
			local filtered = string.gsub(text, "[^%d%.%-]", "")
			if filtered ~= text then
				self.TextBox.Text = filtered
			end
		end))
	end

	self:Register()
	self.Value = ""
	if options.Default then
		self:Set(tostring(options.Default), true)
	end

	return self
end

function Input:_commit(text, enterPressed)
	if self.Value == text and not enterPressed then
		return
	end
	self.Value = text
	self:Emit(text, enterPressed)
end

function Input:Set(value, silent)
	local text = tostring(value)
	self.Value = text
	self.TextBox.Text = text
	if not silent then
		self:Emit(text, false)
	end
end

return Input
end function __DARKLUA_BUNDLE_MODULES.G():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.G if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.G=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Keybinds = __DARKLUA_BUNDLE_MODULES.f()
local Signal = __DARKLUA_BUNDLE_MODULES.e()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Binding = {}
Binding.__index = Binding

local Keybind = setmetatable({}, { __index = BaseComponent })
Keybind.__index = Keybind

local function modeMenu(ctx)
	if ctx._modeMenu then
		return ctx._modeMenu
	end

	local renderer = ctx.Renderer
	local frame = renderer:Box("Field", {
		Name = "KeybindModes",
		Size = UDim2.fromOffset(64, #Keybinds.Modes * 17 + 4),
		Visible = false,
		ZIndex = 20,
		Parent = ctx.Layers.Popups,
	})

	local menu = { Frame = frame, Labels = {} }
	for index, mode in Keybinds.Modes do
		local button = renderer:Button({
			Position = UDim2.fromOffset(1, 2 + (index - 1) * 17),
			Size = UDim2.new(1, -2, 0, 17),
			Parent = frame,
		})
		menu.Labels[mode] = renderer:Text("TextDim", {
			Position = UDim2.fromOffset(5, 0),
			Size = UDim2.new(1, -10, 1, 0),
			Text = mode,
			Parent = button,
		})
		button.MouseButton1Click:Connect(function()
			menu.Target:SetMode(mode)
			ctx.Overlay:Close()
		end)
	end

	ctx._modeMenu = menu
	return menu
end

function Binding.new(ctx, holder, options)
	local renderer = ctx.Renderer
	local self = setmetatable({
		Ctx = ctx,
		Name = options.Text or "Keybind",
		Key = options.Default,
		Mode = options.Mode or "Toggle",
		Active = false,
		Order = options.Order,
		Changed = Signal.new(),
		_callback = options.Callback,
		_flag = options.Flag,
	}, Binding)

	self.Chip = renderer:Box("Field", {
		Size = UDim2.fromOffset(0, 15),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 1,
		Parent = holder,
	})
	self.Label = renderer:Text("Text", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = self.Chip,
	})
	renderer:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 5),
		PaddingRight = UDim.new(0, 5),
		Parent = self.Label,
	})

	local button = renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = self.Chip })
	button.MouseButton1Click:Connect(function()
		Text.set(self.Label, "...")
		ctx.Keybinds:Capture(function(key)
			self:SetKey(key)
		end)
	end)
	local function openModes()
		local menu = modeMenu(ctx)
		menu.Target = self
		for mode, label in menu.Labels do
			ctx.Theme:Bind(label, "TextColor3", mode == self.Mode and "Text" or "TextDim")
		end
		ctx.Overlay:PlaceBelow(menu.Frame, self.Chip, Vector2.new(0, 3))
		ctx.Overlay:Open(self, menu.Frame)
	end
	button.MouseButton2Click:Connect(openModes)
	button.TouchLongPress:Connect(openModes)

	self:_renderKey()
	ctx.Keybinds:Add(self)
	if self._flag then
		ctx.State:Register(self._flag, self)
	end
	if self.Mode == "Always" then
		self:SetActive(true)
	end

	return self
end

function Binding:_renderKey()
	Text.set(self.Label, Keybinds.keyName(self.Key))
	self.Ctx.Theme:Bind(self.Label, "TextColor3", self.Key and "Text" or "TextDim")
end

function Binding:SetKey(key)
	self.Key = key
	self:_renderKey()
	self.Ctx.Keybinds.Changed:Fire()
end

function Binding:SetMode(mode)
	if not table.find(Keybinds.Modes, mode) then
		error(string.format("unknown keybind mode %q", tostring(mode)), 2)
	end
	local wasAlways = self.Mode == "Always"
	self.Mode = mode
	if mode == "Always" then
		self:SetActive(true)
	elseif wasAlways then
		self:SetActive(false)
	end
	self.Ctx.Keybinds.Changed:Fire()
end

function Binding:SetActive(active)
	active = active or self.Mode == "Always"
	if self.Active == active then
		return
	end

	self.Active = active
	self.Changed:Fire(active)
	self.Ctx.Keybinds.Changed:Fire()
	if self._callback then
		task.spawn(self._callback, active)
	end
end

function Binding:Serialize()
	return { Key = Keybinds.serialize(self.Key), Mode = self.Mode }
end

function Binding:Deserialize(data)
	self:SetKey(Keybinds.deserialize(data.Key))
	self:SetMode(data.Mode or "Toggle")
end

function Binding:Destroy()
	self.Ctx.Keybinds:Remove(self)
	if self._flag then
		self.Ctx.State:Unregister(self._flag)
	end
	self.Changed:Destroy()
	self.Chip:Destroy()
end

function Keybind.attach(component, options)
	local binding = Binding.new(component.Ctx, component.Addons, options)
	component.Maid:Give(binding)

	if typeof(component.Value) == "boolean" and options.Sync ~= false then
		binding.Active = component.Value
		binding.Changed:Connect(function(active)
			component:Set(active)
		end)
		component.Changed:Connect(function(value)
			binding:SetActive(value)
		end)
	end

	return binding
end

function Keybind.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Keybind)
	self:Header(0)
	self.Binding = Binding.new(ctx, self.Addons, options)
	self.Maid:Give(self.Binding)
	return self
end

return Keybind
end function __DARKLUA_BUNDLE_MODULES.H():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.H if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.H=v end return v.c end end do local function __modImpl()
local RunService = game:GetService("RunService")

local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Color = __DARKLUA_BUNDLE_MODULES.s()
local Signal = __DARKLUA_BUNDLE_MODULES.e()

local Picker = {}
Picker.__index = Picker

local ColorPicker = setmetatable({}, { __index = BaseComponent })
ColorPicker.__index = ColorPicker

ColorPicker.Modes = { "Static", "Rainbow", "Fade", "Pulse", "Sawtooth", "Strobe" }

local function animate(mode, primary, secondary, phase)
	if mode == "Rainbow" then
		local _, saturation, value = primary:ToHSV()
		return Color3.fromHSV(phase % 1, saturation, value)
	elseif mode == "Fade" then
		return primary:Lerp(secondary, (math.sin(phase * math.pi * 2) + 1) / 2)
	elseif mode == "Pulse" then
		return primary:Lerp(secondary, math.abs(math.sin(phase * math.pi)) ^ 4)
	elseif mode == "Sawtooth" then
		return primary:Lerp(secondary, phase % 1)
	elseif mode == "Strobe" then
		return phase % 1 < 0.5 and primary or secondary
	end
	return primary
end

function Picker.new(ctx, holder, options)
	local self = setmetatable({
		Ctx = ctx,
		Color = options.Default or Color3.new(1, 1, 1),
		Alpha = options.Alpha or 1,
		Mode = "Static",
		Secondary = options.Secondary or Color3.new(1, 1, 1),
		Speed = 1,
		Changed = Signal.new(),
		_callback = options.Callback,
		_flag = options.Flag,
	}, Picker)

	self.Swatch = ctx.Renderer:Create("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(24, 10),
		LayoutOrder = options.Order or 2,
		Parent = holder,
	})
	local outline = ctx.Renderer:Create("UIStroke", {
		LineJoinMode = Enum.LineJoinMode.Miter,
		Parent = self.Swatch,
	})
	ctx.Theme:Bind(outline, "Color", "Outline")

	local button = ctx.Renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = self.Swatch })
	button.MouseButton1Click:Connect(function()
		ctx:GetColorPopup():Show(self)
	end)

	self.Value = self.Color
	self.Swatch.BackgroundColor3 = self.Color
	if self._flag then
		ctx.State:Register(self._flag, self)
	end

	return self
end

function Picker:_publish(color)
	self.Value = color
	self.Swatch.BackgroundColor3 = color
	self.Changed:Fire(color, self.Alpha)
	if self._callback then
		task.spawn(self._callback, color, self.Alpha)
	end
end

function Picker:Set(color, alpha, silent)
	self.Color = color
	self.Alpha = alpha or self.Alpha
	if silent then
		self.Value = color
		self.Swatch.BackgroundColor3 = color
	elseif self.Mode == "Static" then
		self:_publish(color)
	end
end

function Picker:SetAnimation(mode, secondary, speed)
	if not table.find(ColorPicker.Modes, mode) then
		error(string.format("unknown colour mode %q", tostring(mode)), 2)
	end

	self.Mode = mode
	self.Secondary = secondary or self.Secondary
	self.Speed = speed or self.Speed

	if self._step then
		self._step:Disconnect()
		self._step = nil
	end

	if mode == "Static" then
		self:_publish(self.Color)
		return
	end

	local started = os.clock()
	self._step = RunService.Heartbeat:Connect(function()
		local phase = (os.clock() - started) * self.Speed * 0.5
		self:_publish(animate(self.Mode, self.Color, self.Secondary, phase))
	end)
end

function Picker:Serialize()
	return {
		Color = Color.toHex(self.Color, self.Alpha),
		Mode = self.Mode,
		Secondary = Color.toHex(self.Secondary),
		Speed = self.Speed,
	}
end

function Picker:Deserialize(data)
	local color, alpha = Color.fromHex(data.Color)
	if color then
		self:Set(color, alpha)
	end
	self:SetAnimation(data.Mode or "Static", Color.fromHex(data.Secondary or "") or self.Secondary, data.Speed)
end

function Picker:Destroy()
	if self._step then
		self._step:Disconnect()
	end
	if self._flag then
		self.Ctx.State:Unregister(self._flag)
	end
	self.Changed:Destroy()
	self.Swatch:Destroy()
end

function ColorPicker.attach(component, options)
	local picker = Picker.new(component.Ctx, component.Addons, options)
	component.Maid:Give(picker)
	return picker
end

function ColorPicker.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), ColorPicker)
	local showIcon = options.Icon ~= false
	local row = self:Header(options.LabelInset or (showIcon and 19 or 0))

	if showIcon then
		ctx.Renderer:Icon("Color", { Position = UDim2.fromOffset(1, 5), Parent = row })
	end

	self.Picker = Picker.new(ctx, self.Addons, options)
	self.Maid:Give(self.Picker)
	return self
end

return ColorPicker
end function __DARKLUA_BUNDLE_MODULES.I():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.I if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.I=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()

local Label = setmetatable({}, { __index = BaseComponent })
Label.__index = Label

function Label.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Label)

	self.Label = ctx.Renderer:Text(options.Color or "TextDim", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		LineHeight = 0.9,
		Text = options.Text or "",
		Parent = self.Body,
	})
	ctx.Renderer:Create("UIPadding", {
		PaddingTop = UDim.new(0, 3),
		PaddingBottom = UDim.new(0, 3),
		Parent = self.Label,
	})

	return self
end

return Label
end function __DARKLUA_BUNDLE_MODULES.J():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.J if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.J=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Container = __DARKLUA_BUNDLE_MODULES.n()
local Group = __DARKLUA_BUNDLE_MODULES.z()

local Folder = setmetatable({}, { __index = BaseComponent })
Folder.__index = Folder

function Folder.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Folder)
	local renderer = ctx.Renderer

	local row = self:Header(14)
	renderer:Icon("Folder", { Position = UDim2.fromOffset(0, 5), Parent = row })

	self.Group = Group.new(ctx, self, options.Expanded == true)
	self.Maid:Give(self.Group)

	local arrowHolder = renderer:Frame({ Size = UDim2.fromOffset(7, 19), LayoutOrder = 100, Parent = self.Addons })
	local arrow = renderer:Arrow(self.Group.Expanded and "Down" or "Right", {
		Position = UDim2.fromOffset(0, 6),
		Parent = arrowHolder,
	})

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = row })
	self.Group.OnExpanded = function(expanded)
		renderer:PointArrow(arrow, expanded and "Down" or "Right")
	end
	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		self.Group:SetExpanded(not self.Group.Expanded)
	end))

	return self
end

for _, kind in Container.Kinds do
	local method = "Add" .. kind
	Folder[method] = function(self, options)
		return self.Group[method](self.Group, options)
	end
end

function Folder:AddRangeSlider(options)
	return self.Group:AddRangeSlider(options)
end

function Folder:AddButtonRow(buttons)
	return self.Group:AddButtonRow(buttons)
end

return Folder
end function __DARKLUA_BUNDLE_MODULES.K():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.K if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.K=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Text = __DARKLUA_BUNDLE_MODULES.g()

local Table = setmetatable({}, { __index = BaseComponent })
Table.__index = Table

local ROW = 19

function Table.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Table)
	local renderer = ctx.Renderer

	self.Columns = options.Columns
	self.Rows = {}
	self._built = {}

	local height = options.Height or 360
	local row = self:Row(height + 7)
	self.Box = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.new(1, 0, 0, height),
		Parent = row,
	})

	local offset = 0
	self._offsets = {}
	for index, column in self.Columns do
		self._offsets[index] = offset
		renderer:Text("TextDim", {
			Position = UDim2.new(offset, 6, 0, 1),
			Size = UDim2.new(column.Width, -8, 0, ROW),
			Text = column.Name,
			Parent = self.Box,
		})
		if index > 1 then
			renderer:Fill("Border", {
				Position = UDim2.new(offset, 0, 0, 1),
				Size = UDim2.new(0, 1, 1, -2),
				ZIndex = 2,
				Parent = self.Box,
			})
		end
		offset += column.Width
	end
	renderer:Fill("Border", {
		Position = UDim2.fromOffset(1, ROW + 1),
		Size = UDim2.new(1, -2, 0, 1),
		Parent = self.Box,
	})

	self.Scroll = renderer:Scroll({
		Position = UDim2.fromOffset(1, ROW + 3),
		Size = UDim2.new(1, -2, 1, -ROW - 5),
		Parent = self.Box,
	})
	renderer:List(self.Scroll)

	self:SetRows(options.Rows or {})
	return self
end

function Table:_highlight()
	for index, built in self._built do
		built.Button.BackgroundTransparency = index == self.Selected and 0 or 1
		self.Ctx.Theme:Bind(built.Labels[1], "TextColor3", index == self.Selected and "TextDim" or "Text")
	end
end

function Table:SetRows(rows)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	for _, built in self._built do
		built.Button:Destroy()
	end
	table.clear(self._built)
	self.Rows = rows

	for index, cells in rows do
		local button = renderer:Button({
			Size = UDim2.new(1, 0, 0, ROW),
			LayoutOrder = index,
			Parent = self.Scroll,
		})
		ctx.Theme:Bind(button, "BackgroundColor3", "Button")

		local labels = {}
		for column, text in cells do
			labels[column] = renderer:Text(column == 1 and "Text" or "TextDim", {
				Position = UDim2.new(self._offsets[column], 5, 0, 0),
				Size = UDim2.new(self.Columns[column].Width, -8, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = tostring(text),
				Parent = button,
			})
		end

		button.MouseButton1Click:Connect(function()
			self:Select(index)
		end)
		self._built[index] = { Button = button, Labels = labels }
	end

	if self.Selected and not rows[self.Selected] then
		self.Selected = nil
	end
	self:_highlight()
end

function Table:Select(index, silent)
	self.Selected = index
	self:_highlight()
	if not silent then
		self:Emit(index, self.Rows[index])
	end
end

function Table:SetCell(row, column, text, color)
	local built = self._built[row]
	if not built then
		error(string.format("row %s does not exist", tostring(row)), 2)
	end

	self.Rows[row][column] = text
	local label = built.Labels[column]
	Text.set(label, tostring(text))
	if color then
		self.Ctx.Theme:Paint(label, color)
	else
		self.Ctx.Theme:Bind(label, "TextColor3", column == 1 and "Text" or "TextDim")
	end
end

return Table
end function __DARKLUA_BUNDLE_MODULES.L():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.L if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.L=v end return v.c end end do local function __modImpl()
local BaseComponent = __DARKLUA_BUNDLE_MODULES.y()
local Container = __DARKLUA_BUNDLE_MODULES.n()

local Split = setmetatable({}, { __index = BaseComponent })
Split.__index = Split

local GAP = 9

function Split.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Split)
	local renderer = ctx.Renderer
	local ratio = options.Ratio or 0.5

	local row = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = self.Body,
	})

	local function side(position, size)
		local holder = renderer:Frame({
			Position = position,
			Size = size,
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = row,
		})
		renderer:List(holder)
		return Container.new(ctx, holder)
	end

	self.Left = side(UDim2.new(), UDim2.new(ratio, -GAP / 2, 0, 0))
	self.Right = side(UDim2.new(ratio, GAP / 2, 0, 0), UDim2.new(1 - ratio, -GAP / 2, 0, 0))
	self.Maid:Give(self.Left)
	self.Maid:Give(self.Right)

	return self
end

return Split
end function __DARKLUA_BUNDLE_MODULES.M():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.M if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.M=v end return v.c end end do local function __modImpl()
local Players = game:GetService("Players")

local Animator = __DARKLUA_BUNDLE_MODULES.b()
local Fonts = __DARKLUA_BUNDLE_MODULES.d()
local Keybinds = __DARKLUA_BUNDLE_MODULES.f()
local Overlay = __DARKLUA_BUNDLE_MODULES.h()
local Renderer = __DARKLUA_BUNDLE_MODULES.i()
local State = __DARKLUA_BUNDLE_MODULES.j()
local Theme = __DARKLUA_BUNDLE_MODULES.k()
local Window = __DARKLUA_BUNDLE_MODULES.r()
local ColorPopup = __DARKLUA_BUNDLE_MODULES.t()
local KeybindList = __DARKLUA_BUNDLE_MODULES.u()
local Notifications = __DARKLUA_BUNDLE_MODULES.v()
local Watermark = __DARKLUA_BUNDLE_MODULES.w()
local SettingsTab = __DARKLUA_BUNDLE_MODULES.x()
local Environment = __DARKLUA_BUNDLE_MODULES.c()
local Signal = __DARKLUA_BUNDLE_MODULES.e()

local Library = {
	Version = "1.0.0",
	Folder = "kohaku",
	Themes = Theme.PresetOrder,
	Unloaded = Signal.new(),
}

local COMPONENTS = {
	Toggle = __DARKLUA_BUNDLE_MODULES.A(),
	Slider = __DARKLUA_BUNDLE_MODULES.B(),
	Dropdown = __DARKLUA_BUNDLE_MODULES.D(),
	List = __DARKLUA_BUNDLE_MODULES.E(),
	Button = __DARKLUA_BUNDLE_MODULES.F(),
	Input = __DARKLUA_BUNDLE_MODULES.G(),
	Keybind = __DARKLUA_BUNDLE_MODULES.H(),
	ColorPicker = __DARKLUA_BUNDLE_MODULES.I(),
	Label = __DARKLUA_BUNDLE_MODULES.J(),
	Folder = __DARKLUA_BUNDLE_MODULES.K(),
	Table = __DARKLUA_BUNDLE_MODULES.L(),
	Split = __DARKLUA_BUNDLE_MODULES.M(),
}

local function resolveGuiParent()
	local gethui = Environment.fn("gethui")
	if gethui then
		return gethui()
	end

	local accessible, coreGui = pcall(function()
		local service = game:GetService("CoreGui")
		local probe = Instance.new("Folder")
		probe.Parent = service
		probe:Destroy()
		return service
	end)
	if accessible then
		return coreGui
	end

	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

function Library:_ensure()
	if self._ready then
		return
	end
	self._ready = true

	self.Scale = 1
	self.Windows = {}
	self.Components = COMPONENTS
	self.Theme = Theme.new()
	self.Animator = Animator.new()
	self.Renderer = Renderer.new(self.Theme)
	self.Keybinds = Keybinds.new()
	self.State = State.new(self.Folder .. "/configs", "cfg")
	self.ThemeStore = State.new(self.Folder .. "/themes", "theme")
	self.Flags = self.State.Flags

	local renderer = self.Renderer
	self.Gui = renderer:Create("ScreenGui", {
		Name = "Kohaku",
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		DisplayOrder = 9999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = self.GuiParent or resolveGuiParent(),
	})
	self.Root = renderer:Frame({ Name = "Root", Size = UDim2.fromScale(1, 1), Parent = self.Gui })
	self.UIScale = renderer:Create("UIScale", { Parent = self.Root })

	self.Layers = {}
	for index, name in { "Hud", "Windows", "Notifications", "Popups" } do
		self.Layers[name] = renderer:Frame({
			Name = name,
			Size = UDim2.fromScale(1, 1),
			ZIndex = index,
			Parent = self.Root,
		})
	end

	self.Overlay = Overlay.new(self, self.Layers.Popups)
	self.Notifications = Notifications.new(self)
end

function Library:GetColorPopup()
	if not self._colorPopup then
		self._colorPopup = ColorPopup.new(self)
	end
	return self._colorPopup
end

function Library:CreateWindow(options)
	options = options or {}
	if not self._ready then
		self.Folder = options.Folder or self.Folder
		self.GuiParent = options.Parent or self.GuiParent
	end
	self:_ensure()

	local window = Window.new(self, options)
	table.insert(self.Windows, window)

	if not self.Watermark and options.Hud ~= false then
		self.Watermark = Watermark.new(self, options.Title or "Window", options.User or Players.LocalPlayer.Name)
		self.KeybindList = KeybindList.new(self)
	end

	return window
end

function Library:AddSettingsTab(window, name)
	return SettingsTab.build(self, window, name or "Settings")
end

function Library:Notify(titleOrOptions, text, duration)
	self:_ensure()
	local options = titleOrOptions
	if typeof(options) ~= "table" then
		options = { Title = tostring(titleOrOptions), Text = text, Duration = duration }
	end
	self.Notifications:Push(options)
end

function Library:SetScale(scale)
	self:_ensure()
	self.Scale = scale
	self.UIScale.Scale = scale
	self.Root.Size = UDim2.fromScale(1 / scale, 1 / scale)
end

function Library:SetTheme(name)
	self:_ensure()
	self.Theme:Apply(name)
end

function Library:AddFont(name, sources, apply)
	local family, reason = Fonts.load(self.Folder .. "/fonts", name, sources)
	if not family then
		return false, reason
	end

	Theme.Fonts[name] = family
	if not table.find(Theme.FontOrder, name) then
		table.insert(Theme.FontOrder, name)
	end
	if self.FontDropdown then
		self.FontDropdown:SetOptions(Theme.FontOrder, true)
	end
	if apply then
		self:_ensure()
		if self.FontDropdown then
			self.FontDropdown:Set(name)
		else
			self.Theme:SetFont(name)
		end
	end
	return true
end

function Library:SaveConfig(name)
	self.State:Write(name, self.State:Export())
end

function Library:LoadConfig(name)
	local data = self.State:Read(name)
	if not data then
		return false
	end
	self.State:Import(data)
	return true
end

function Library:Unload()
	if not self._ready then
		return
	end
	self._ready = false

	for _, window in table.clone(self.Windows) do
		window:Destroy()
	end
	if self.Watermark then
		self.Watermark:Destroy()
		self.KeybindList:Destroy()
		self.Watermark, self.KeybindList = nil, nil
	end

	self.Notifications:Destroy()
	self.Overlay:Destroy()
	self.Keybinds:Destroy()
	self.State:Destroy()
	self.ThemeStore:Destroy()
	self.Theme:Destroy()
	self.Gui:Destroy()
	self._colorPopup, self._modeMenu, self.FontDropdown = nil, nil, nil

	self.Unloaded:Fire()
end

return Library
end function __DARKLUA_BUNDLE_MODULES.N():typeof(__modImpl())local v=__DARKLUA_BUNDLE_MODULES.cache.N if not v then v={c=__modImpl()}__DARKLUA_BUNDLE_MODULES.cache.N=v end return v.c end end end
return __DARKLUA_BUNDLE_MODULES.a()(__DARKLUA_BUNDLE_MODULES.N())
