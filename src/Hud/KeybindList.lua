local Dragger = require(script.Parent.Parent.Core.Dragger)
local Keybinds = require(script.Parent.Parent.Core.Keybinds)

local KeybindList = {}
KeybindList.__index = KeybindList

local HOME = UDim2.fromOffset(250, 284)
local ROW = 21
local TOP = 31
local MIN_WIDTH = 178

function KeybindList.new(ctx)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, ActiveOnly = false, _rows = {} }, KeybindList)

	self.Frame = renderer:Box("Background", {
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
