local Section = require(script.Parent.Section)

local Tab = {}
Tab.__index = Tab

local GAP = 9

function Tab.new(ctx, window, name)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx, Name = name, Sections = { Left = {}, Right = {}, Full = {} } }, Tab)

	self.Page = renderer:Frame({
		Name = name,
		Position = UDim2.fromOffset(GAP, 30 + GAP),
		Size = UDim2.new(1, -GAP * 2, 1, -30 - GAP * 2),
		Visible = false,
		Parent = window.PageBox,
	})
	self.Columns = {
		Left = renderer:Frame({ Size = UDim2.new(0.5, -4, 1, 0), Parent = self.Page }),
		Right = renderer:Frame({
			Position = UDim2.new(0.5, 5, 0, 0),
			Size = UDim2.new(0.5, -5, 1, 0),
			Parent = self.Page,
		}),
		Full = renderer:Frame({ Size = UDim2.fromScale(1, 1), Parent = self.Page }),
	}

	self.Page:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:Layout()
	end)

	return self
end

function Tab:AddSection(options)
	options = options or {}
	local side = options.Side or "Left"
	if not self.Columns[side] then
		error(string.format("unknown section side %q", tostring(side)), 2)
	end

	local section = Section.new(self.Ctx, self.Columns[side], options)
	table.insert(self.Sections[side], section)
	section.ContentChanged:Connect(function()
		self:Layout()
	end)
	self:Layout()
	return section
end

function Tab:AddTabbedSection(options)
	if not options or not options.Tabs then
		error("AddTabbedSection requires a Tabs list", 2)
	end
	return self:AddSection(options)
end

function Tab:Layout()
	if self._queued then
		return
	end
	self._queued = true

	task.defer(function()
		self._queued = false
		for side, sections in self.Sections do
			local available = self.Columns[side].AbsoluteSize.Y / self.Ctx.Scale
			local y = 0
			for _, section in sections do
				local remaining = math.max(available - y, 0)
				local height = section.Fill and remaining or math.min(section:NaturalHeight(), remaining)
				section.Frame.Position = UDim2.fromOffset(0, y)
				section.Frame.Size = UDim2.new(1, 0, 0, height)
				y += height + GAP
			end
		end
	end)
end

function Tab:Destroy()
	for _, sections in self.Sections do
		for _, section in sections do
			section:Destroy()
		end
	end
	self.Page:Destroy()
end

return Tab
