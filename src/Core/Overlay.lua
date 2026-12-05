local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Text = require("../Utilities/Text")

local Overlay = {}
Overlay.__index = Overlay

local REOPEN_GUARD = 0.25

function Overlay.new(ctx, layer)
	local self = setmetatable({ Ctx = ctx, Layer = layer }, Overlay)
	local renderer = ctx.Renderer

	self.Tip = renderer:Box("Field", {
		Name = "Tooltip",
		AutomaticSize = Enum.AutomaticSize.XY,
		Visible = false,
		ZIndex = 50,
		Parent = layer,
	})
	renderer:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 7),
		PaddingRight = UDim.new(0, 7),
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 5),
		Parent = self.Tip,
	})
	self.TipLabel = renderer:Text("Text", {
		AutomaticSize = Enum.AutomaticSize.XY,
		Parent = self.Tip,
	})

	self._input = UserInputService.InputBegan:Connect(function(input)
		local kind = input.UserInputType
		local pointer = kind == Enum.UserInputType.MouseButton1
			or kind == Enum.UserInputType.MouseButton2
			or kind == Enum.UserInputType.Touch

		if pointer and self._frame and not self:Contains(self._frame, input.Position) then
			self:Close()
		end
	end)

	return self
end

function Overlay:Mouse()
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end

function Overlay:Contains(frame, point)
	local position, size = frame.AbsolutePosition, frame.AbsoluteSize
	return point.X >= position.X
		and point.X <= position.X + size.X
		and point.Y >= position.Y
		and point.Y <= position.Y + size.Y
end

function Overlay:ToLayer(point)
	return (Vector2.new(point.X, point.Y) - self.Layer.AbsolutePosition) / self.Ctx.Scale
end

function Overlay:Open(owner, frame, onClose)
	if self._closedOwner == owner and os.clock() - self._closedAt < REOPEN_GUARD then
		return false
	end

	self:Close()
	self._owner, self._frame, self._onClose = owner, frame, onClose
	frame.Visible = true
	return true
end

function Overlay:Close()
	local frame, onClose = self._frame, self._onClose
	if not frame then
		return
	end

	self._closedOwner, self._closedAt = self._owner, os.clock()
	self._owner, self._frame, self._onClose = nil, nil, nil
	frame.Visible = false
	if onClose then
		onClose()
	end
end

function Overlay:IsOpen(owner)
	return self._owner == owner
end

function Overlay:PlaceBelow(frame, anchor, offset)
	local corner = anchor.AbsolutePosition + Vector2.new(0, anchor.AbsoluteSize.Y)
	local point = self:ToLayer(corner) + (offset or Vector2.zero)
	frame.Position = UDim2.fromOffset(math.round(point.X), math.round(point.Y))
end

function Overlay:AttachTooltip(target, text)
	local connections = {}

	local function follow()
		local point = self:ToLayer(self:Mouse())
		self.Tip.Position = UDim2.fromOffset(point.X + 14, point.Y + 12)
	end

	table.insert(connections, target.MouseEnter:Connect(function()
		self._tipOwner = target
		Text.set(self.TipLabel, text)
		follow()
		self.Tip.Visible = true
	end))
	table.insert(connections, target.MouseMoved:Connect(follow))
	table.insert(connections, target.MouseLeave:Connect(function()
		if self._tipOwner == target then
			self._tipOwner = nil
			self.Tip.Visible = false
		end
	end))

	return function()
		for _, connection in connections do
			connection:Disconnect()
		end
		if self._tipOwner == target then
			self.Tip.Visible = false
		end
	end
end

function Overlay:Destroy()
	self._input:Disconnect()
end

return Overlay
