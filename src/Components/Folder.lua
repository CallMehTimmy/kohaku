local BaseComponent = require("./BaseComponent")
local Container = require("./Container")
local Group = require("./Group")

local Folder = setmetatable({}, { __index = BaseComponent })
Folder.__index = Folder

function Folder.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Folder)
	local renderer = ctx.Renderer

	local row = self:Header(14)
	renderer:Icon("Folder", { Position = UDim2.fromOffset(0, 5), Parent = row })

	self.Group = Group.new(ctx, self, options.Expanded == true)
	self.Maid:Give(self.Group)

	local arrowHolder = renderer:Frame({ Size = UDim2.fromOffset(7, 19), LayoutOrder = 100, Parent = self.Addons })
	local arrow = renderer:Arrow(self.Group.Expanded and "Down" or "Right", {
		Position = UDim2.fromOffset(0, 6),
		Parent = arrowHolder,
	})

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = row })
	self.Group.OnExpanded = function(expanded)
		renderer:PointArrow(arrow, expanded and "Down" or "Right")
	end
	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		self.Group:SetExpanded(not self.Group.Expanded)
	end))

	return self
end

for _, kind in Container.Kinds do
	local method = "Add" .. kind
	Folder[method] = function(self, options)
		return self.Group[method](self.Group, options)
	end
end

function Folder:AddRangeSlider(options)
	return self.Group:AddRangeSlider(options)
end

function Folder:AddButtonRow(buttons)
	return self.Group:AddButtonRow(buttons)
end

return Folder
