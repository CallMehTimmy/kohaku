local UserInputService = game:GetService("UserInputService")

local Color = require(script.Parent.Parent.Utilities.Color)
local Container = require(script.Parent.Container)
local TabBar = require(script.Parent.TabBar)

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

	self.Frame = renderer:Box("Background", {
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
	local overlay = self.Ctx.Overlay
	local button = self.Ctx.Renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 6, Parent = target })

	button.MouseButton1Down:Connect(function()
		local function update()
			local mouse = overlay:Mouse()
			local position, size = target.AbsolutePosition, target.AbsoluteSize
			onMove(
				math.clamp((mouse.X - position.X) / size.X, 0, 1),
				math.clamp((mouse.Y - position.Y) / size.Y, 0, 1)
			)
		end
		update()

		local moved, ended
		moved = UserInputService.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement then
				update()
			end
		end)
		ended = UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				moved:Disconnect()
				ended:Disconnect()
			end
		end)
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
