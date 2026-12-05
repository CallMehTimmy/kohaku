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
