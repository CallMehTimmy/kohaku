local BaseComponent = require("./BaseComponent")
local Group = require("./Group")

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
