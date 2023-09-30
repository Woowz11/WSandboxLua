local lib = require 'woowzlibbary'
local game = require 'gamelibbary'

local gs = {}

function gs.StartGame(GameStartSettings)
	
	lib.Print(GameStartSettings["MapSize"][1])
end

return gs