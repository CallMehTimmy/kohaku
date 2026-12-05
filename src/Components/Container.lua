local Container = {}
Container.__index = Container

Container.Kinds = {
	"Toggle", "Slider", "Dropdown", "List", "Button", "Input",
	"Keybind", "ColorPicker", "Label", "Folder", "Table", "Split",
}

function Container.new(ctx, holder)
	return setmetatable({ Ctx = ctx, Holder = holder, Components = {}, _order = 0 }, Container)
end

function Container:NextOrder()
	self._order += 1
	return self._order
end

function Container:Add(kind, options)
	local class = self.Ctx.Components[kind]
	if not class then
		error(string.format("unknown component %q", tostring(kind)), 2)
	end

	options = options or {}
	if options.Flag and self.Ctx.State.Flags[options.Flag] then
		error(string.format("duplicate flag %q", options.Flag), 3)
	end

	local component = class.new(self.Ctx, self, options)
	table.insert(self.Components, component)
	if self.OnAdded then
		self:OnAdded(component)
	end
	return component
end

for _, kind in Container.Kinds do
	Container["Add" .. kind] = function(self, options)
		return self:Add(kind, options)
	end
end

function Container:AddRangeSlider(options)
	options.Range = true
	return self:Add("Slider", options)
end

function Container:AddButtonRow(buttons)
	return self:Add("Button", { Buttons = buttons })
end

function Container:Destroy()
	for _, component in self.Components do
		component:Destroy()
	end
	table.clear(self.Components)
end

return Container
