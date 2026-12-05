local BaseComponent = require(script.Parent.BaseComponent)

local Label = setmetatable({}, { __index = BaseComponent })
Label.__index = Label

function Label.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Label)

	self.Label = ctx.Renderer:Text(options.Color or "TextDim", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		LineHeight = 0.9,
		Text = options.Text or "",
		Parent = self.Body,
	})
	ctx.Renderer:Create("UIPadding", {
		PaddingTop = UDim.new(0, 3),
		PaddingBottom = UDim.new(0, 3),
		Parent = self.Label,
	})

	return self
end

return Label
