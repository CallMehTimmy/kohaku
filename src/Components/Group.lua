local Container = require("./Container")

local Group = setmetatable({}, { __index = Container })
Group.__index = Group

local INDENT = 17

function Group.new(ctx, owner, expanded)
	local renderer = ctx.Renderer

	local clip = renderer:Frame({
		Name = "Group",
		Size = UDim2.new(1, 0, 0, 0),
		ClipsDescendants = true,
		LayoutOrder = 1000,
		Parent = owner.Body,
	})
	local holder = renderer:Frame({
		Position = UDim2.fromOffset(INDENT, 0),
		Size = UDim2.new(1, -INDENT, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = clip,
	})

	local self = setmetatable(Container.new(ctx, holder), Group)
	self.Clip = clip
	self.Layout = renderer:List(holder)
	self.Rail = renderer:Fill("Border", {
		Position = UDim2.fromOffset(5, 0),
		Size = UDim2.fromOffset(1, 0),
		Parent = clip,
	})
	self.Expanded = expanded ~= false

	self.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		self:_resize(false)
	end)
	self:_resize(false)

	return self
end

function Group:OnAdded(component)
	self.Ctx.Renderer:Fill("Border", {
		Name = "Tick",
		Position = UDim2.fromOffset(5 - INDENT, 9),
		Size = UDim2.fromOffset(7, 1),
		Parent = component.Root,
	})
end

function Group:_resize(animated)
	local content = self.Layout.AbsoluteContentSize.Y / self.Ctx.Scale
	local height = self.Expanded and content or 0

	if self._tween then
		self._tween:Cancel()
		self._tween = nil
	end

	self.Rail.Size = UDim2.fromOffset(1, math.max(content - 9, 0))
	local goal = UDim2.new(1, 0, 0, height)
	if animated then
		self._tween = self.Ctx.Animator:Tween(self.Clip, { Size = goal })
	else
		self.Clip.Size = goal
	end
end

function Group:SetExpanded(expanded)
	if self.Expanded ~= expanded then
		self.Expanded = expanded
		self:_resize(true)
		if self.OnExpanded then
			self.OnExpanded(expanded)
		end
	end
end

return Group
