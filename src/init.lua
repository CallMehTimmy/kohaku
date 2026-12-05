local Players = game:GetService("Players")

local Animator = require("@self/Animation/Animator")
local Fonts = require("@self/Core/Fonts")
local Keybinds = require("@self/Core/Keybinds")
local Overlay = require("@self/Core/Overlay")
local Renderer = require("@self/Core/Renderer")
local State = require("@self/Core/State")
local Theme = require("@self/Core/Theme")
local Window = require("@self/Core/Window")
local ColorPopup = require("@self/Components/ColorPopup")
local KeybindList = require("@self/Hud/KeybindList")
local Notifications = require("@self/Hud/Notifications")
local Watermark = require("@self/Hud/Watermark")
local SettingsTab = require("@self/Addons/SettingsTab")
local Environment = require("@self/Utilities/Environment")
local Signal = require("@self/Utilities/Signal")

local Library = {
	Version = "1.0.0",
	Folder = "kohaku",
	Themes = Theme.PresetOrder,
	Unloaded = Signal.new(),
}

local COMPONENTS = {
	Toggle = require("@self/Components/Toggle"),
	Slider = require("@self/Components/Slider"),
	Dropdown = require("@self/Components/Dropdown"),
	List = require("@self/Components/List"),
	Button = require("@self/Components/Button"),
	Input = require("@self/Components/Input"),
	Keybind = require("@self/Components/Keybind"),
	ColorPicker = require("@self/Components/ColorPicker"),
	Label = require("@self/Components/Label"),
	Folder = require("@self/Components/Folder"),
	Table = require("@self/Components/Table"),
	Split = require("@self/Components/Split"),
}

local function resolveGuiParent()
	local gethui = Environment.fn("gethui")
	if gethui then
		return gethui()
	end

	local accessible, coreGui = pcall(function()
		local service = game:GetService("CoreGui")
		local probe = Instance.new("Folder")
		probe.Parent = service
		probe:Destroy()
		return service
	end)
	if accessible then
		return coreGui
	end

	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

function Library:_ensure()
	if self._ready then
		return
	end
	self._ready = true

	self.Scale = 1
	self.Windows = {}
	self.Components = COMPONENTS
	self.Theme = Theme.new()
	self.Animator = Animator.new()
	self.Renderer = Renderer.new(self.Theme)
	self.Keybinds = Keybinds.new()
	self.State = State.new(self.Folder .. "/configs", "cfg")
	self.ThemeStore = State.new(self.Folder .. "/themes", "theme")
	self.Flags = self.State.Flags

	local renderer = self.Renderer
	self.Gui = renderer:Create("ScreenGui", {
		Name = "Kohaku",
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		DisplayOrder = 9999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = self.GuiParent or resolveGuiParent(),
	})
	self.Root = renderer:Frame({ Name = "Root", Size = UDim2.fromScale(1, 1), Parent = self.Gui })
	self.UIScale = renderer:Create("UIScale", { Parent = self.Root })

	self.Layers = {}
	for index, name in { "Hud", "Windows", "Notifications", "Popups" } do
		self.Layers[name] = renderer:Frame({
			Name = name,
			Size = UDim2.fromScale(1, 1),
			ZIndex = index,
			Parent = self.Root,
		})
	end

	self.Overlay = Overlay.new(self, self.Layers.Popups)
	self.Notifications = Notifications.new(self)
end

function Library:GetColorPopup()
	if not self._colorPopup then
		self._colorPopup = ColorPopup.new(self)
	end
	return self._colorPopup
end

function Library:CreateWindow(options)
	options = options or {}
	if not self._ready then
		self.Folder = options.Folder or self.Folder
		self.GuiParent = options.Parent or self.GuiParent
	end
	self:_ensure()

	local window = Window.new(self, options)
	table.insert(self.Windows, window)

	if not self.Watermark and options.Hud ~= false then
		self.Watermark = Watermark.new(self, options.Title or "Window", options.User or Players.LocalPlayer.Name)
		self.KeybindList = KeybindList.new(self)
	end

	return window
end

function Library:AddSettingsTab(window, name)
	return SettingsTab.build(self, window, name or "Settings")
end

function Library:Notify(titleOrOptions, text, duration)
	self:_ensure()
	local options = titleOrOptions
	if typeof(options) ~= "table" then
		options = { Title = tostring(titleOrOptions), Text = text, Duration = duration }
	end
	self.Notifications:Push(options)
end

function Library:SetScale(scale)
	self:_ensure()
	self.Scale = scale
	self.UIScale.Scale = scale
	self.Root.Size = UDim2.fromScale(1 / scale, 1 / scale)
end

function Library:SetTheme(name)
	self:_ensure()
	self.Theme:Apply(name)
end

function Library:AddFont(name, sources, apply)
	local family, reason = Fonts.load(self.Folder .. "/fonts", name, sources)
	if not family then
		return false, reason
	end

	Theme.Fonts[name] = family
	if not table.find(Theme.FontOrder, name) then
		table.insert(Theme.FontOrder, name)
	end
	if self.FontDropdown then
		self.FontDropdown:SetOptions(Theme.FontOrder, true)
	end
	if apply then
		self:_ensure()
		if self.FontDropdown then
			self.FontDropdown:Set(name)
		else
			self.Theme:SetFont(name)
		end
	end
	return true
end

function Library:SaveConfig(name)
	self.State:Write(name, self.State:Export())
end

function Library:LoadConfig(name)
	local data = self.State:Read(name)
	if not data then
		return false
	end
	self.State:Import(data)
	return true
end

function Library:Unload()
	if not self._ready then
		return
	end
	self._ready = false

	for _, window in table.clone(self.Windows) do
		window:Destroy()
	end
	if self.Watermark then
		self.Watermark:Destroy()
		self.KeybindList:Destroy()
		self.Watermark, self.KeybindList = nil, nil
	end

	self.Notifications:Destroy()
	self.Overlay:Destroy()
	self.Keybinds:Destroy()
	self.State:Destroy()
	self.ThemeStore:Destroy()
	self.Theme:Destroy()
	self.Gui:Destroy()
	self._colorPopup, self._modeMenu, self.FontDropdown = nil, nil, nil

	self.Unloaded:Fire()
end

return Library
