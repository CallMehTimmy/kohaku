local RunService = game:GetService("RunService")

local BaseComponent = require(script.Parent.BaseComponent)
local Color = require(script.Parent.Parent.Utilities.Color)
local Signal = require(script.Parent.Parent.Utilities.Signal)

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
