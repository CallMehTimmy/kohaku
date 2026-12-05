local Notifications = {}
Notifications.__index = Notifications

local GAP = 7
local SINGLE = 29
local DOUBLE = 48

function Notifications.new(ctx)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Enabled = true, _order = 0 }, Notifications)

	self.Holder = renderer:Frame({
		Name = "Notifications",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 8, 1, -8),
		Size = UDim2.new(0, 400, 1, -16),
		Parent = ctx.Layers.Notifications,
	})
	local list = renderer:List(self.Holder, 0)
	list.VerticalAlignment = Enum.VerticalAlignment.Bottom

	return self
end

function Notifications:Push(options)
	if not self.Enabled then
		return
	end

	local ctx = self.Ctx
	local renderer, animator = ctx.Renderer, ctx.Animator
	local height = options.Text and DOUBLE or SINGLE
	self._order += 1

	local slot = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = self._order,
		Parent = self.Holder,
	})
	local card = renderer:Box("Background", {
		Position = UDim2.new(-1, 0, 0, 0),
		Size = UDim2.fromOffset(0, height),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = slot,
	})

	local function line(token, text, y)
		local label = renderer:Text(token, {
			Position = UDim2.fromOffset(0, y),
			Size = UDim2.fromOffset(0, 19),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = text,
			Parent = card,
		})
		renderer:Create("UIPadding", {
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 9),
			Parent = label,
		})
	end
	line("Text", options.Title or "", 5)
	if options.Text then
		line("TextDim", options.Text, 24)
	end

	animator:Tween(slot, { Size = UDim2.new(1, 0, 0, height + GAP) })
	animator:Tween(card, { Position = UDim2.new(0, 0, 0, 0) })

	task.delay(options.Duration or 4, function()
		if not slot.Parent then
			return
		end
		animator:Tween(card, { Position = UDim2.new(-1, 0, 0, 0) })
		local collapse = animator:Tween(slot, { Size = UDim2.new(1, 0, 0, 0) })
		collapse.Completed:Once(function()
			slot:Destroy()
		end)
	end)
end

function Notifications:Destroy()
	self.Holder:Destroy()
end

return Notifications
