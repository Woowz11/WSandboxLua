local lib = require 'woowzlibbary/woowzlibbary'

local data = {}

data.Tiles = {

["Solid"] = {
	["empty"] = 
	{["Texture"] = {["Alpha"] = "nil",["Sprite"] = {"nil",false}},
	["Physic"] = "none",
	["Name"] = "Empty"},
	
	["dirt"] = 
	{["Texture"] = { ["Alpha"] = "dirt_a", ["Sprite"] = {"dirt",true,10}},
	["Physic"] = "ground",
	["Name"] = "Dirt" },
	
	["stone"] = {},
	
	["sand"] = {}
},

["NotSolid"] = {
	["vacuum"] = {["Texture"] = {
		["Alpha"] = "nil",
		["Sprite"] = {"nil",false}
	},
	["Physic"] = "none" },
	
	["air"] = {["Texture"] = {
		["Alpha"] = "nil",
		["Sprite"] = {"nil",false}
	},
	["Physic"] = "none" },
	
	["water"] = {}
}

}

return data