local UserInputService = game:GetService("UserInputService")

local Signal = require(script.Parent.Parent.Utilities.Signal)

local Keybinds = {}
Keybinds.__index = Keybinds

Keybinds.Modes = { "Toggle", "Hold", "Always" }

local SHORT_NAMES = {
	LeftShift = "Shift", RightShift = "RShift", LeftControl = "Ctrl", RightControl = "RCtrl",
	LeftAlt = "Alt", RightAlt = "RAlt", MouseButton1 = "MB1", MouseButton2 = "MB2",
	MouseButton3 = "MB3", Return = "Enter", Backspace = "Back", CapsLock = "Caps",
	PageUp = "PgUp", PageDown = "PgDn", One = "1", Two = "2", Three = "3", Four = "4",
	Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0",
}

function Keybinds.keyName(key)
	if not key then
		return "-"
	end
	return SHORT_NAMES[key.Name] or key.Name
end

function Keybinds.keyFromInput(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then
		return input.KeyCode
	end
	local kind = input.UserInputType
	if
		kind == Enum.UserInputType.MouseButton1
		or kind == Enum.UserInputType.MouseButton2
		or kind == Enum.UserInputType.MouseButton3
	then
		return kind
	end
	return nil
end

function Keybinds.serialize(key)
	return key and { tostring(key.EnumType), key.Name } or nil
end

function Keybinds.deserialize(data)
	if not data then
		return nil
	end
	local enum = data[1] == "UserInputType" and Enum.UserInputType or Enum.KeyCode
	local ok, item = pcall(function()
		return enum[data[2]]
	end)
	return ok and item or nil
end

function Keybinds.new()
	local self = setmetatable({ Bindings = {}, Changed = Signal.new() }, Keybinds)

	self._began = UserInputService.InputBegan:Connect(function(input, processed)
		local key = Keybinds.keyFromInput(input)
		if not key then
			return
		end

		if self._capture then
			local capture = self._capture
			self._capture = nil
			capture(key ~= Enum.KeyCode.Escape and key ~= Enum.KeyCode.Backspace and key or nil)
			return
		end

		if processed and input.UserInputType == Enum.UserInputType.Keyboard then
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end

		for _, binding in self.Bindings do
			if binding.Key == key then
				if binding.Mode == "Toggle" then
					binding:SetActive(not binding.Active)
				elseif binding.Mode == "Hold" then
					binding:SetActive(true)
				end
			end
		end
	end)

	self._ended = UserInputService.InputEnded:Connect(function(input)
		local key = Keybinds.keyFromInput(input)
		for _, binding in self.Bindings do
			if binding.Key == key and binding.Mode == "Hold" then
				binding:SetActive(false)
			end
		end
	end)

	return self
end

function Keybinds:Capture(callback)
	self._capture = callback
end

function Keybinds:Add(binding)
	self._added = (self._added or 0) + 1
	binding.Order = binding.Order or self._added
	table.insert(self.Bindings, binding)
	table.sort(self.Bindings, function(a, b)
		return a.Order < b.Order
	end)
	self.Changed:Fire()
end

function Keybinds:Remove(binding)
	local index = table.find(self.Bindings, binding)
	if index then
		table.remove(self.Bindings, index)
		self.Changed:Fire()
	end
end

function Keybinds:Destroy()
	self._began:Disconnect()
	self._ended:Disconnect()
	self.Changed:Destroy()
end

return Keybinds
