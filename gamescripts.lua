local lib = require 'woowzlibbary/woowzlibbary'
local game = require 'gamelibbary'

local gs = {}

gs.Settings = {
	Camera = {
		Speed = 3
	}
}

gs.WorldInfo = {
	Tiles = {}
}

function gs.Movement()
	local camx,camy = 0,0
	if lib.Keyboard["up"] then
		camy = camy + 1
	end
	if lib.Keyboard["down"] then
		camy = camy - 1
	end
	if lib.Keyboard["left"] then
		camx = camx + 1
	end
	if lib.Keyboard["right"] then
		camx = camx - 1
	end
	lib.Settings.CameraPosition = {lib.Settings.CameraPosition[1]+camx*gs.Settings.Camera.Speed,lib.Settings.CameraPosition[2]+camy*gs.Settings.Camera.Speed}
end

function gs.CreateTile(x,y)
	local shader = love.graphics.newShader[[
	
extern Image sprite;

vec4 effect( vec4 color, Image mainsprite, vec2 uv, vec2 screen_coords ){
	vec4 pixel = Texel(sprite,uv);
	return pixel;
}

	]]
	shader:send("sprite",lib.Load.Sprite("test2.png"))
	
	lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("test.png"),{1,1},shader)
	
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