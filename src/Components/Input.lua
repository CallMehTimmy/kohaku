local BaseComponent = require(script.Parent.BaseComponent)

local Input = setmetatable({}, { __index = BaseComponent })
Input.__index = Input

function Input.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Input)
	local renderer = ctx.Renderer

	local top = 3
	if options.Text then
		self:Header(0)
		top = 1
	end

	local row = self:Row(top + 24)
	self.Box = renderer:Box("Field", {
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 0, 20),
		Parent = row,
	})
	self.TextBox = renderer:Input({
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		PlaceholderText = options.Placeholder or "",
		ClearTextOnFocus = options.ClearOnFocus == true,
		Parent = self.Box,
	})

	local stroke = self.Box.Border.Stroke
	self.Maid:Give(self.TextBox.Focused:Connect(function()
		ctx.Theme:Bind(stroke, "Color", "TextDim")
	end))
	self.Maid:Give(self.TextBox.FocusLost:Connect(function(enterPressed)
		ctx.Theme:Bind(stroke, "Color", "Border")
		self:_commit(self.TextBox.Text, enterPressed)
	end))

	if options.Numeric then
		self.Maid:Give(self.TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			local text = self.TextBox.Text
			local filtered = string.gsub(text, "[^%d%.%-]", "")
			if filtered ~= text then
				self.TextBox.Text = filtered
			end
		end))
	end

	self:Register()
	self.Value = ""
	if options.Default then
		self:Set(tostring(options.Default), true)
	end

	return self
end

function Input:_commit(text, enterPressed)
	if self.Value == text and not enterPressed then
		return
	end
	self.Value = text
	self:Emit(text, enterPressed)
end

function Input:Set(value, silent)
	local text = tostring(value)
	self.Value = text
	self.TextBox.Text = text
	if not silent then
		self:Emit(text, false)
	end
end

return Input
