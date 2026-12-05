local HttpService = game:GetService("HttpService")

local Environment = require("../Utilities/Environment")

local Fonts = {}

local function extension(source)
	local path = string.lower(string.gsub(source, "[?#].*$", ""))
	local found = string.match(path, "%.(%a+)$")
	return (found == "otf" or found == "ttf") and found or "ttf"
end

local function ensureFolder(folder)
	local make, exists = Environment.fn("makefolder"), Environment.fn("isfolder")
	if not make then
		return
	end
	local path = ""
	for part in string.gmatch(folder, "[^/]+") do
		path = path == "" and part or path .. "/" .. part
		if not (exists and exists(path)) then
			make(path)
		end
	end
end

function Fonts.load(folder, name, sources)
	local write = Environment.fn("writefile")
	local exists = Environment.fn("isfile")
	local asset = Environment.fn("getcustomasset") or Environment.fn("getsynasset")
	if not (write and asset) then
		return nil, "executor has no writefile / getcustomasset"
	end
	if typeof(sources) == "string" then
		sources = { Regular = sources }
	end
	if typeof(sources) ~= "table" or typeof(sources.Regular) ~= "string" then
		return nil, "expected a url, a file path or { Regular = ..., Bold = ... }"
	end

	local slug = string.gsub(string.lower(name), "[^%w]+", "_")
	slug = string.gsub(string.gsub(slug, "^_+", ""), "_+$", "")

	local function resolve(source, face)
		if string.match(source, "^https?://") then
			local path = string.format("%s/%s_%s.%s", folder, slug, face, extension(source))
			if not (exists and exists(path)) then
				write(path, game:HttpGet(source))
			end
			return asset(path)
		end
		if exists and not exists(source) then
			error(string.format("font file %q not found", source), 0)
		end
		return asset(source)
	end

	local ok, result = pcall(function()
		ensureFolder(folder)
		local regular = resolve(sources.Regular, "regular")
		local bold = sources.Bold and resolve(sources.Bold, "bold") or regular

		local path = string.format("%s/%s.json", folder, slug)
		write(path, HttpService:JSONEncode({
			name = name,
			faces = {
				{ name = "Regular", weight = 400, style = "normal", assetId = regular },
				{ name = "Medium", weight = 500, style = "normal", assetId = regular },
				{ name = "SemiBold", weight = 600, style = "normal", assetId = bold },
				{ name = "Bold", weight = 700, style = "normal", assetId = bold },
			},
		}))
		return asset(path)
	end)
	if not ok then
		return nil, tostring(result)
	end
	return result
end

return Fonts
