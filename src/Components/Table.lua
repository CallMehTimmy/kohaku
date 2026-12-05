local BaseComponent = require("./BaseComponent")
local Text = require("../Utilities/Text")

local Table = setmetatable({}, { __index = BaseComponent })
Table.__index = Table

local ROW = 19

function Table.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Table)
	local renderer = ctx.Renderer

	self.Columns = options.Columns
	self.Rows = {}
	self._built = {}

	local height = options.Height or 360
	local row = self:Row(height + 7)
	self.Box = renderer:Box("Inset", {
		Position = UDim2.fromOffset(0, 3),
		Size = UDim2.new(1, 0, 0, height),
		Parent = row,
	})

	local offset = 0
	self._offsets = {}
	for index, column in self.Columns do
		self._offsets[index] = offset
		renderer:Text("TextDim", {
			Position = UDim2.new(offset, 6, 0, 1),
			Size = UDim2.new(column.Width, -8, 0, ROW),
			Text = column.Name,
			Parent = self.Box,
		})
		if index > 1 then
			renderer:Fill("Border", {
				Position = UDim2.new(offset, 0, 0, 1),
				Size = UDim2.new(0, 1, 1, -2),
				ZIndex = 2,
				Parent = self.Box,
			})
		end
		offset += column.Width
	end
	renderer:Fill("Border", {
		Position = UDim2.fromOffset(1, ROW + 1),
		Size = UDim2.new(1, -2, 0, 1),
		Parent = self.Box,
	})

	self.Scroll = renderer:Scroll({
		Position = UDim2.fromOffset(1, ROW + 3),
		Size = UDim2.new(1, -2, 1, -ROW - 5),
		Parent = self.Box,
	})
	renderer:List(self.Scroll)

	self:SetRows(options.Rows or {})
	return self
end

function Table:_highlight()
	for index, built in self._built do
		built.Button.BackgroundTransparency = index == self.Selected and 0 or 1
		self.Ctx.Theme:Bind(built.Labels[1], "TextColor3", index == self.Selected and "TextDim" or "Text")
	end
end

function Table:SetRows(rows)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	for _, built in self._built do
		built.Button:Destroy()
	end
	table.clear(self._built)
	self.Rows = rows

	for index, cells in rows do
		local button = renderer:Button({
			Size = UDim2.new(1, 0, 0, ROW),
			LayoutOrder = index,
			Parent = self.Scroll,
		})
		ctx.Theme:Bind(button, "BackgroundColor3", "Button")

		local labels = {}
		for column, text in cells do
			labels[column] = renderer:Text(column == 1 and "Text" or "TextDim", {
				Position = UDim2.new(self._offsets[column], 5, 0, 0),
				Size = UDim2.new(self.Columns[column].Width, -8, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = tostring(text),
				Parent = button,
			})
		end

		button.MouseButton1Click:Connect(function()
			self:Select(index)
		end)
		self._built[index] = { Button = button, Labels = labels }
	end

	if self.Selected and not rows[self.Selected] then
		self.Selected = nil
	end
	self:_highlight()
end

function Table:Select(index, silent)
	self.Selected = index
	self:_highlight()
	if not silent then
		self:Emit(index, self.Rows[index])
	end
end

function Table:SetCell(row, column, text, color)
	local built = self._built[row]
	if not built then
		error(string.format("row %s does not exist", tostring(row)), 2)
	end

	self.Rows[row][column] = text
	local label = built.Labels[column]
	Text.set(label, tostring(text))
	if color then
		self.Ctx.Theme:Paint(label, color)
	else
		self.Ctx.Theme:Bind(label, "TextColor3", column == 1 and "Text" or "TextDim")
	end
end

return Table
