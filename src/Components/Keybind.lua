local BaseComponent = require("./BaseComponent")
local Keybinds = require("../Core/Keybinds")
local Signal = require("../Utilities/Signal")
local Text = require("../Utilities/Text")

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
