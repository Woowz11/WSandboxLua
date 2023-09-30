local lib = require 'woowzlibbary/woowzlibbary'
local game = require 'gamelibbary'

local gs = {}

gs.WorldInfo = {
	Tiles = {}
}

function gs.CreateTile(x,y)
	local shader = love.graphics.newShader[[
vec4 effect( vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords ){
  if(texture_coords.x > 0.5){
    return vec4(1.0,0.0,0.0,1.0);
  }
  else
  {
    return vec4(0.0,0.0,1.0,1.0);
  }
}
	]]
	lib.DrawQuad(x-1,y-1,{1,1,1},1,shader)
	gs.WorldInfo.Tiles[lib.ToString(x)..","..lib.ToString(y)] = lib.ToString(x)..","..lib.ToString(y)
end

function gs.StartGame(GameStartSettings)
	gs.WorldInfo.GameStartSettings = GameStartSettings
	local x,y = 1,1
	while(x<gs.WorldInfo.GameStartSettings["MapSize"][1]+1) do
		while(y<gs.WorldInfo.GameStartSettings["MapSize"][2]+1) do
			gs.CreateTile(x,y)
			y = y + 1
		end
		y = 1
		x = x + 1
	end
end

return gs