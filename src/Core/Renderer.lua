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
