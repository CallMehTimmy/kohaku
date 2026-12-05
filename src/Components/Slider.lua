local UserInputService = game:GetService("UserInputService")

local BaseComponent = require(script.Parent.BaseComponent)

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
	self.Maid:Give(hit.MouseButton1Down:Connect(function()
		self:_beginDrag()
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
		self.ValueLabel.Text = self:_format(low) .. " - " .. self:_format(high)
	else
		low, high = self.Min, self._value
		self.ValueLabel.Text = self:_format(high)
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

function Slider:_beginDrag()
	local overlay = self.Ctx.Overlay
	local start = self:_valueAt(overlay:Mouse().X)

	if self.Range then
		local low, high = self._value[1], self._value[2]
		self._handle = math.abs(start - low) < math.abs(start - high) and 1 or 2
	end

	local function update()
		local value = self:_valueAt(overlay:Mouse().X)
		if self.Range then
			local range = table.clone(self._value)
			range[self._handle] = value
			if range[1] > range[2] then
				range[self._handle] = range[3 - self._handle]
			end
			self:Set(range)
		else
			self:Set(value)
		end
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
	self.Maid:Give(moved)
	self.Maid:Give(ended)
end

return Slider
