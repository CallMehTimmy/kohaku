local Color = {}

function Color.toHex(color, alpha)
	return string.format(
		"#%02X%02X%02X%02X",
		math.round(color.R * 255),
		math.round(color.G * 255),
		math.round(color.B * 255),
		math.round((alpha or 1) * 255)
	)
end

function Color.fromHex(text)
	local digits = string.gsub(text, "[^%x]", "")
	if #digits ~= 6 and #digits ~= 8 then
		return nil
	end

	local color = Color3.fromRGB(
		tonumber(string.sub(digits, 1, 2), 16),
		tonumber(string.sub(digits, 3, 4), 16),
		tonumber(string.sub(digits, 5, 6), 16)
	)
	local alpha = #digits == 8 and tonumber(string.sub(digits, 7, 8), 16) / 255 or 1

	return color, alpha
end

function Color.toRgbaText(color, alpha)
	return string.format(
		"%d, %d, %d, %d",
		math.round(color.R * 255),
		math.round(color.G * 255),
		math.round(color.B * 255),
		math.round((alpha or 1) * 255)
	)
end

function Color.fromRgbaText(text)
	local channels = {}
	for value in string.gmatch(text, "%d+") do
		table.insert(channels, math.clamp(tonumber(value), 0, 255))
	end
	if #channels < 3 then
		return nil
	end

	return Color3.fromRGB(channels[1], channels[2], channels[3]), (channels[4] or 255) / 255
end

return Color
