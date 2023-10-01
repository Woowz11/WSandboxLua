local lib = require 'woowzlibbary/woowzlibbary'
local data = require 'gamedata'

local game = {}

function game.GetTileInfo(solid,name)
	local s = "NotSolid"
	if solid == true then
		s = "Solid"
	end
	return data.Tiles[s][name]
end

return game