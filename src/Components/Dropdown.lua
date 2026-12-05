local BaseComponent = require("./BaseComponent")
local OptionList = require("./OptionList")
local Text = require("../Utilities/Text")

local Dropdown = setmetatable({}, { __index = BaseComponent })
Dropdown.__index = Dropdown

local SEARCH_HEIGHT = 21

function Dropdown.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Dropdown)
	local renderer = ctx.Renderer

	self.Multi = options.Multi == true
	self.MaxVisible = options.MaxVisible or 6
	self.Open = false
	self._selected = {}
	self._options = {}

	local top = 3
	if options.Text then
		self:Header(0)
		top = 1
	end

	local row = self:Row(top + 20)
	self.Box = renderer:Box("Field", {
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 0, 20),
		Parent = row,
	})
	self.ValueLabel = renderer:Text("Text", {
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -24, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = self.Box,
	})
	self.Arrow = renderer:Arrow("Down", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 6),
		Parent = self.Box,
	})

	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), Parent = self.Box })
	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		self:SetOpen(not self.Open)
	end))

	self.Clip = renderer:Frame({
		Size = UDim2.new(1, 0, 0, 0),
		ClipsDescendants = true,
		LayoutOrder = 500,
		Parent = self.Body,
	})
	self.Panel = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 1),
		Size = UDim2.new(1, 0, 0, 0),
		Parent = self.Clip,
	})

	local listHolder = self.Panel
	if options.Search then
		self.Search = renderer:Input({
			Position = UDim2.fromOffset(6, 1),
			Size = UDim2.new(1, -12, 0, SEARCH_HEIGHT - 2),
			PlaceholderText = "Search",
			Parent = self.Panel,
		})
		renderer:Fill("Border", {
			Position = UDim2.fromOffset(1, SEARCH_HEIGHT - 1),
			Size = UDim2.new(1, -2, 0, 1),
			Parent = self.Panel,
		})
		listHolder = renderer:Frame({
			Position = UDim2.fromOffset(0, SEARCH_HEIGHT),
			Size = UDim2.new(1, 0, 1, -SEARCH_HEIGHT),
			Parent = self.Panel,
		})
		self.Maid:Give(self.Search:GetPropertyChangedSignal("Text"):Connect(function()
			self:_resize(true)
		end))
	end

	self.List = OptionList.new(ctx, listHolder, function(name)
		self:_pick(name)
	end)

	self.Maid:Give(self.Clip:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_reveal()
	end))

	renderer:Frame({ Size = UDim2.new(1, 0, 0, 4), LayoutOrder = 600, Parent = self.Body })

	self:Register()
	self:SetOptions(options.Options or {}, true)
	if options.Default ~= nil then
		self:Set(options.Default, true)
	else
		self:_render()
	end

	return self
end

function Dropdown:_render()
	local names = {}
	for _, name in self._options do
		if self._selected[name] then
			table.insert(names, name)
		end
	end

	local empty = #names == 0
	Text.set(self.ValueLabel, empty and (self.Options.Placeholder or "None") or table.concat(names, ", "))
	self.Ctx.Theme:Bind(self.ValueLabel, "TextColor3", empty and "TextDim" or "Text")
	self.List:SetSelected(self._selected)

	if self.Multi then
		self.Value = names
	else
		self.Value = names[1]
	end
end

function Dropdown:_resize(animated)
	local visible = self.List:Filter(self.Search and self.Search.Text or "")
	local rows = math.min(visible, self.MaxVisible)
	local panel = rows * OptionList.RowHeight + 3 + (self.Search and SEARCH_HEIGHT or 0)

	self.Panel.Size = UDim2.new(1, 0, 0, panel)
	local goal = { Size = UDim2.new(1, 0, 0, self.Open and panel + 1 or 0) }
	if animated then
		self.Ctx.Animator:Tween(self.Clip, goal)
	else
		self.Clip.Size = goal.Size
	end
end

function Dropdown:_reveal()
	local scroll = self.Open and self.Root:FindFirstAncestorWhichIsA("ScrollingFrame")
	if not scroll then
		return
	end

	local bottom = self.Clip.AbsolutePosition.Y + self.Clip.AbsoluteSize.Y
	local overflow = bottom - (scroll.AbsolutePosition.Y + scroll.AbsoluteWindowSize.Y)
	if overflow > 0 then
		scroll.CanvasPosition += Vector2.new(0, overflow)
	end
end

function Dropdown:SetOpen(open)
	if self.Open == open then
		return
	end
	self.Open = open
	self.Ctx.Renderer:PointArrow(self.Arrow, open and "Up" or "Down")
	if open and self.Search then
		self.Search.Text = ""
	end
	self:_resize(true)
end

function Dropdown:_pick(name)
	if self.Multi then
		local selected = table.clone(self._selected)
		selected[name] = not selected[name] or nil
		self._selected = selected
	else
		if self._selected[name] and self.Options.AllowNone then
			self._selected = {}
		else
			self._selected = { [name] = true }
		end
		self:SetOpen(false)
	end

	self:_render()
	self:Emit(self.Value)
end

function Dropdown:SetOptions(options, silent)
	self._options = table.clone(options)
	for name in self._selected do
		if not table.find(options, name) then
			self._selected[name] = nil
		end
	end

	self.List:SetOptions(options)
	self:_resize(false)
	self:_render()
	if not silent then
		self:Emit(self.Value)
	end
end

function Dropdown:Set(value, silent)
	local selected = {}
	if typeof(value) == "table" then
		for _, name in value do
			selected[name] = true
		end
	elseif value ~= nil then
		selected[value] = true
	end

	self._selected = selected
	self:_render()
	if not silent then
		self:Emit(self.Value)
	end
end

return Dropdown
