local OptionList = {}
OptionList.__index = OptionList

OptionList.RowHeight = 17

function OptionList.new(ctx, parent, onPick)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Rows = {}, Selected = {}, _onPick = onPick }, OptionList)

	self.Scroll = renderer:Scroll({
		Position = UDim2.fromOffset(1, 2),
		Size = UDim2.new(1, -2, 1, -4),
		Parent = parent,
	})
	renderer:List(self.Scroll)
	renderer:WatchScroll(self.Scroll, renderer:Fade("Inset", parent))

	return self
end

function OptionList:SetOptions(options)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	for _, row in self.Rows do
		row.Button:Destroy()
	end
	table.clear(self.Rows)

	for index, name in options do
		local button = renderer:Button({
			Size = UDim2.new(1, 0, 0, OptionList.RowHeight),
			LayoutOrder = index,
			BackgroundTransparency = 1,
			Parent = self.Scroll,
		})
		ctx.Theme:Bind(button, "BackgroundColor3", "Button")
		local label = renderer:Text("TextDim", {
			Position = UDim2.fromOffset(5, 0),
			Size = UDim2.new(1, -10, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = name,
			Parent = button,
		})

		button.MouseEnter:Connect(function()
			ctx.Animator:Tween(button, { BackgroundTransparency = 0 }, 0.4)
		end)
		button.MouseLeave:Connect(function()
			ctx.Animator:Tween(button, { BackgroundTransparency = 1 }, 0.4)
		end)
		button.MouseButton1Click:Connect(function()
			self._onPick(name)
		end)

		table.insert(self.Rows, { Name = name, Button = button, Label = label })
	end

	self:SetSelected(self.Selected)
end

function OptionList:SetSelected(selected)
	self.Selected = selected
	for _, row in self.Rows do
		self.Ctx.Theme:Bind(row.Label, "TextColor3", selected[row.Name] and "Text" or "TextDim")
	end
end

function OptionList:Filter(query)
	query = string.lower(query)
	local visible = 0
	for _, row in self.Rows do
		local match = query == "" or string.find(string.lower(row.Name), query, 1, true) ~= nil
		row.Button.Visible = match
		if match then
			visible += 1
		end
	end
	return visible
end

return OptionList
