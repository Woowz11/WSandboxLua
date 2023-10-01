local lib = require 'woowzlibbary/woowzlibbary'
local game = require 'gamelibbary'

local gs = {}

gs.Settings = {
	Camera = {
		Speed = 3,
		ZoomSpeed = 0.02
	}
}

gs.WorldInfo = {
	Tiles = {}
}

local function UpdateCamera(camx,camy,zoom)
	lib.Settings.CameraZoom = lib.Settings.CameraZoom * (zoom)
	lib.Settings.CameraPosition = {lib.Settings.CameraPosition[1]+camx*gs.Settings.Camera.Speed/lib.Settings.CameraZoom,lib.Settings.CameraPosition[2]+camy*gs.Settings.Camera.Speed/lib.Settings.CameraZoom}
end

local function Zoom(i)
	local mousex,mousey = love.mouse.getPosition()
	local zoom = 1
	local camx,camy = 0,0
	zoom = zoom + i*gs.Settings.Camera.ZoomSpeed
	--local w = love.graphics.getWidth() / 2 / (lib.Settings.CameraZoom*love.graphics.getWidth())
	--local h = love.graphics.getHeight() / 2 / (lib.Settings.CameraZoom*love.graphics.getHeight())
	--camx = camx + () --camx - w
	--camy = math.floor((mousey-((mousey-camy)/lib.Settings.CameraZoom)*(lib.Settings.CameraZoom*zoom))+0.5)  --camy - h
	UpdateCamera(camx,camy,zoom)
end

function love.wheelmoved(wx, wy)
	if not (wy == 0) then
		Zoom(wy)
	end
end

function gs.Movement()
	local camx,camy = 0,0
	local zoom = 1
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
	
	if lib.Keyboard["="] then
		Zoom(0.5)
	end
	if lib.Keyboard["-"] then
		Zoom(-0.5)
	end
	
	UpdateCamera(camx,camy,zoom)
end

function gs.CreateTileShader(x,y,sprite,alpha)
	local shader = lib.Load.Shader("tile.glsl")
	shader:send("PosX",math.abs(math.floor((x-1)/10)*10-(x-1)))
	shader:send("PosY",math.abs(math.floor((y-1)/10)*10-(y-1)))
	shader:send("alpha",lib.Load.Sprite(alpha))
	shader:send("sprite",lib.Load.Sprite(sprite))
end

function gs.CreateTile(x,y)
	lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,"test.png","dirt_a.png"),math.random(-100,100))
	
	lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,"dirt.png","dirt_a.png"),math.random(-100,100)-100)
	
	gs.WorldInfo.Tiles[lib.ToString(x)..","..lib.ToString(y)] = lib.ToString(x)..","..lib.ToString(y)
end

function gs.StartGame(GameStartSettings)
	gs.WorldInfo.GameStartSettings = GameStartSettings
	lib.Print("Start Generate world ["..tostring(gs.WorldInfo.GameStartSettings["MapSize"][1]+1) ..","..tostring(gs.WorldInfo.GameStartSettings["MapSize"][2]+1) .."]")
	local x,y = 1,1
	while(x<gs.WorldInfo.GameStartSettings["MapSize"][1]+1) do
		while(y<gs.WorldInfo.GameStartSettings["MapSize"][2]+1) do
			gs.CreateTile(x,y)
			y = y + 1
		end
		y = 1
		x = x + 1
	end
	lib.Print("World Generated!")
end

return gs