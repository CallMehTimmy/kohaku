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

function Renderer:Text(token, properties, bold)
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = ""
	self.Theme:BindText(label, bold)
	self.Theme:Bind(label, "TextColor3", token)
	self:_shadow(label)
	return apply(label, properties)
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
		{ 0, 1, 5, 1, "d9a441" }, { 0, 2, 10, 1, "f2c94c" }, { 0, 3, 10, 5, "f7dc82" },
		{ 0, 8, 10, 1, "c99a3a" },
	},
	Color = {
		{ 0, 0, 9, 9, "e9eef7" }, { 0, 0, 9, 2, "6f9be8" }, { 5, 4, 4, 5, "5f8fe0" },
		{ 1, 5, 3, 3, "f2c94c" },
	},
}

function Renderer:Icon(name, properties)
	local holder = self:Frame({ Size = UDim2.fromOffset(10, 9) })
	for _, rect in ICONS[name] do
		self:Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromHex(rect[5]),
			Position = UDim2.fromOffset(rect[1], rect[2]),
			Size = UDim2.fromOffset(rect[3], rect[4]),
			Parent = holder,
		})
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
