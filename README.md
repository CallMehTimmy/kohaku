<div align="center">

# kohaku

**A clean, dark UI library for Roblox.**

![Luau](https://img.shields.io/badge/Luau-00A2FF?style=flat-square&logo=lua&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)
![Version](https://img.shields.io/badge/version-1.0.0-lightgrey?style=flat-square)

<img src="assets/preview.png" alt="preview" width="900">

</div>

## Features

- Toggles, sliders (int / float / range), dropdowns (single, multi, searchable), lists, buttons, inputs, keybinds, colorpickers, tables
- Nested groups and folders with a tree view
- Tabbed sections, two column layout, auto sizing
- 10 built in themes + live theme editor
- Config and theme saving with autoload
- Watermark, keybind list and notifications
- DPI scaling, draggable + resizable window
- Mouse and touch input, works on mobile executors
- Single file, no assets, no dependencies

## Getting started

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/CallMehTimmy/kohaku/main/dist/kohaku.lua"))()

local Window = Library:CreateWindow({
    Title = "kohaku",
    Subtitle = os.date("%b %d, %Y"),
    Build = "Build 1.0",
    Size = UDim2.fromOffset(600, 640),
})

local Tab = Window:AddTab("Main")
local Section = Tab:AddSection({ Title = "General", Side = "Left" })

Section:AddToggle({
    Text = "Enabled",
    Flag = "enabled",
    Default = true,
    Callback = function(value)
        print(value)
    end,
})

Section:AddSlider({ Text = "Amount", Min = 0, Max = 100, Default = 50, Suffix = "%" })
Section:AddDropdown({ Text = "Mode", Options = { "A", "B", "C" }, Default = "A" })

Library:AddSettingsTab(Window)
Library:Notify("Loaded", "Welcome back")
```

Want to see everything at once? Run the demo:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/CallMehTimmy/kohaku/main/dist/reference.lua"))()
```

## Screenshots

| Combat | Settings | Players |
| :---: | :---: | :---: |
| <img src="assets/combat.png" width="280"> | <img src="assets/settings.png" width="280"> | <img src="assets/players.png" width="280"> |

## Docs

<details>
<summary><b>Window</b></summary>

```lua
local Window = Library:CreateWindow({ Title, Subtitle, Build, User, Size })

Window:AddTab(name)
Window:SelectTab(name)
Window:SetVisible(bool)
```
</details>

<details>
<summary><b>Sections</b></summary>

```lua
local Section = Tab:AddSection({ Title = "Section", Side = "Left" }) -- "Left" | "Right" | "Full"

local Tabbed = Tab:AddTabbedSection({ Tabs = { "General", "Extra" }, Side = "Right" })
local General = Tabbed:GetTab("General")
```
</details>

<details>
<summary><b>Elements</b></summary>

```lua
Section:AddToggle({ Text, Default, Flag, Tooltip, Callback })
Section:AddSlider({ Text, Min, Max, Step, Default, Suffix, Flag, Callback })
Section:AddRangeSlider({ Text, Min, Max, Step, Default = { 250, 750 } })
Section:AddDropdown({ Text, Options, Default, Multi, Search, AllowNone })
Section:AddList({ Options, Search, Rows })
Section:AddButton({ Text, Confirm, Callback })
Section:AddButtonRow({ { Text = "A" }, { Text = "B" } })
Section:AddInput({ Text, Placeholder, Numeric, Callback })
Section:AddKeybind({ Text, Default = Enum.KeyCode.F, Mode = "Toggle" }) -- Toggle | Hold | Always
Section:AddColorPicker({ Text, Default = Color3.new(1, 1, 1) })
Section:AddLabel({ Text })
Section:AddFolder({ Text })
Section:AddTable({ Columns, Rows, Height })
```

Toggles can hold extras:

```lua
local Toggle = Section:AddToggle({ Text = "ESP" })
Toggle:AddKeybind({ Default = Enum.KeyCode.X, Mode = "Hold" })
Toggle:AddColorPicker({ Default = Color3.fromRGB(214, 98, 150) })

local Group = Toggle:AddGroup()
Group:AddToggle({ Text = "Filled" })
```
</details>

<details>
<summary><b>Library</b></summary>

```lua
Library:Notify(title, text, duration)
Library:SetTheme("Tokyo Night")
Library:SetScale(1.25)
Library:AddFont(name, url, apply) -- or { Regular = url, Bold = url }, or file paths
Library:SaveConfig(name)
Library:LoadConfig(name)
Library:Unload()

Library.Flags.enabled:Set(false)
Library.Flags.enabled.Value
```
</details>

## Compatibility

Only `loadstring` and `game:HttpGet` are needed to run it. Everything else is optional and picked up when your executor has it:

| Function | Used for | Without it |
| --- | --- | --- |
| `gethui` | hiding the gui | falls back to CoreGui, then PlayerGui |
| `writefile` / `readfile` | saving configs and themes | kept in memory for the session |
| `listfiles` | listing saved configs | tracked in an index file |
| `getcustomasset` | custom fonts with `AddFont` | returns `false`, built-in fonts stay |
| `isfile` / `isfolder` / `makefolder` / `delfile` | file checks and cleanup | handled with fallbacks |

You can also pass your own parent: `Library:CreateWindow({ Parent = someGui })`.

## Themes

`Kohaku` `Snuffhax` `Tokyo Night` `Rose Pine` `Catppuccin` `Dracula` `Gruvbox` `One Dark` `Gamesense` `Lavender`

## Building

Source lives in `src/` and gets bundled into `dist/` with [darklua](https://github.com/seaofvoices/darklua).

```
rokit install
darklua process src/init.lua dist/kohaku.lua
darklua process examples/Demo.lua dist/reference.lua
```

## License

MIT
