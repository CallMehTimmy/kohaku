local BaseComponent = require(script.Parent.BaseComponent)
local Container = require(script.Parent.Container)

local Split = setmetatable({}, { __index = BaseComponent })
Split.__index = Split

local GAP = 9

function Split.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Split)
	local renderer = ctx.Renderer
	local ratio = options.Ratio or 0.5

	local row = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = self.Body,
	})

	local function side(position, size)
		local holder = renderer:Frame({
			Position = position,
			Size = size,
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = row,
		})
		renderer:List(holder)
		return Container.new(ctx, holder)
	end

	self.Left = side(UDim2.new(), UDim2.new(ratio, -GAP / 2, 0, 0))
	self.Right = side(UDim2.new(ratio, GAP / 2, 0, 0), UDim2.new(1 - ratio, -GAP / 2, 0, 0))
	self.Maid:Give(self.Left)
	self.Maid:Give(self.Right)

	return self
end

return Split
