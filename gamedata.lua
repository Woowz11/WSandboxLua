local lib = require 'woowzlibbary/woowzlibbary'

local data = {}

data.Tiles = {

["Solid"] = {
	["empty"] = {["Texture"] = {
		["Alpha"] = "nil",
		["Sprite"] = {"nil",false}
	} },
	["dirt"] = {["Texture"] = {
		["Alpha"] = "dirt_a",
		["Sprite"] = {"dirt",true,10}
	} },
	["stone"] = {},
	["sand"] = {}
},

["NotSolid"] = {
	["vacuum"] = {["Texture"] = {
		["Alpha"] = "nil",
		["Sprite"] = {"nil",false}
	} },
	["air"] = {["Texture"] = {
		["Alpha"] = "nil",
		["Sprite"] = {"nil",false}
	} },
	["water"] = {}
}

}

return data