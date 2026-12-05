local BaseComponent = require(script.Parent.BaseComponent)
local OptionList = require(script.Parent.OptionList)

local List = setmetatable({}, { __index = BaseComponent })
List.__index = List

function List.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), List)
	local renderer = ctx.Renderer

	if options.Text then
		self:Header(0)
	end

	if options.Search then
		local row = self:Row(25)
		local field = renderer:Box("Field", {
			Position = UDim2.fromOffset(0, 3),
			Size = UDim2.new(1, 0, 0, 20),
			Parent = row,
		})
		self.Search = renderer:Input({
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 1, 0),
			PlaceholderText = options.Placeholder or "Search",
			Parent = field,
		})
		self.Maid:Give(self.Search:GetPropertyChangedSignal("Text"):Connect(function()
			self.List:Filter(self.Search.Text)
		end))
	end

	local rows = options.Rows or 4
	local height = options.Height or rows * OptionList.RowHeight + 6
	local row = self:Row(height + 7)
	self.Box = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.new(1, 0, 0, height),
		Parent = row,
	})

	self.List = OptionList.new(ctx, self.Box, function(name)
		self:Set(name)
	end)

	self:Register()
	self:SetOptions(options.Options or {})
	if options.Default then
		self:Set(options.Default, true)
	end

	return self
end

function List:SetOptions(options)
	self.List:SetOptions(options)
	if self.Value and not table.find(options, self.Value) then
		self.Value = nil
		self.List:SetSelected({})
	end
	if self.Search then
		self.List:Filter(self.Search.Text)
	end
end

function List:Set(value, silent)
	self.Value = value
	self.List:SetSelected(value and { [value] = true } or {})
	if not silent then
		self:Emit(value)
	end
end

return List
