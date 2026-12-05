local Maid = require("../Utilities/Maid")
local Signal = require("../Utilities/Signal")
local Text = require("../Utilities/Text")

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
