local Maid = {}
Maid.__index = Maid

function Maid.new()
	return setmetatable({ _items = {} }, Maid)
end

function Maid:Give(item)
	table.insert(self._items, item)
	return item
end

function Maid:Clean()
	local items = self._items
	self._items = {}

	for index = #items, 1, -1 do
		local item = items[index]
		local kind = typeof(item)

		if kind == "RBXScriptConnection" then
			item:Disconnect()
		elseif kind == "Instance" then
			item:Destroy()
		elseif kind == "function" then
			item()
		elseif kind == "table" then
			if item.Destroy then
				item:Destroy()
			elseif item.Disconnect then
				item:Disconnect()
			end
		end
	end
end

Maid.Destroy = Maid.Clean

return Maid
