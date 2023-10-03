local lib = require 'woowzlibbary/woowzlibbary'
local game = require 'gamelibbary'

local gs = {}

gs.Settings = {
	Camera = {
		Speed = 3,
		ZoomSpeed = 0.02
	},
	Spawn = {
		DefaultTiles = {"empty","vacuum"}
	}
}

gs.WorldInfo = {
	Tiles = {}
}

function gs.Install()
	for tile, info in pairs(game.data.Tiles["Solid"]) do
		game.data.Tiles["Solid"][tile]["Solid"] = true
		game.data.Tiles["Solid"][tile]["ID"] = tile
	end
	for tile, info in pairs(game.data.Tiles["NotSolid"]) do
		game.data.Tiles["NotSolid"][tile]["Solid"] = false
		game.data.Tiles["NotSolid"][tile]["ID"] = tile
	end

	gs.Settings.Spawn.DefaultTiles[1] = game.GetTileInfo(true,gs.Settings.Spawn.DefaultTiles[1])
	gs.Settings.Spawn.DefaultTiles[2] = game.GetTileInfo(false,gs.Settings.Spawn.DefaultTiles[2])
end

local function UpdateCamera(camx,camy,zoom)
	lib.Settings.CameraZoom = lib.Settings.CameraZoom * (zoom)
	lib.Settings.CameraPosition = {lib.Settings.CameraPosition[1]+camx*gs.Settings.Camera.Speed/lib.Settings.CameraZoom,lib.Settings.CameraPosition[2]+camy*gs.Settings.Camera.Speed/lib.Settings.CameraZoom}
end

local function Zoom(i)
	local mousex,mousey = love.mouse.getPosition()
	local zoom = 1
	local camx,camy = 0,0
	zoom = zoom + i*gs.Settings.Camera.ZoomSpeed
	UpdateCamera(camx,camy,zoom)
end

function love.wheelmoved(wx, wy)
	if not (wy == 0) then
		Zoom(wy)
	end
end

function gs.PlayerMovement(dt)
	if lib.Mouse.Pressed[1] then
		x, y = lib.MouseWorldPosition()
		game.SetTile(x,y,game.GetTileInfo(true,"dirt"))
	elseif lib.Mouse.Pressed[2] then
		x, y = lib.MouseWorldPosition()
		print(game.GetTileFromPos(x,y)["Name"])
	end
end

function gs.Movement(dt)
	local camx,camy = 0,0
	local zoom = 1
	if lib.Keyboard["up"] then
		camy = camy + 1*dt
	end
	if lib.Keyboard["down"] then
		camy = camy - 1*dt
	end
	if lib.Keyboard["left"] then
		camx = camx + 1*dt
	end
	if lib.Keyboard["right"] then
		camx = camx - 1*dt
	end
	
	if lib.Keyboard["="] then
		Zoom(0.5)
	end
	if lib.Keyboard["-"] then
		Zoom(-0.5)
	end
	
	UpdateCamera(camx,camy,zoom)
end

function gs.CreateTileShader(x,y,sprite,alpha,trasparency)
	local shader = lib.Load.Shader("tile.glsl")
	shader:send("PosX",math.abs(math.floor((x-1)/10)*10-(x-1)))
	shader:send("PosY",math.abs(math.floor((y-1)/10)*10-(y-1)))
	shader:send("alpha",lib.Load.Sprite(alpha))
	shader:send("sprite",lib.Load.Sprite(sprite))
	shader:send("trasparency",trasparency)
	return shader
end

function gs.CreateTile(x,y)
	local solid, notsolid = gs.Settings.Spawn.DefaultTiles[1],gs.Settings.Spawn.DefaultTiles[2]
	local id1 = lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,notsolid["Texture"]["Sprite"][1]..".png",notsolid["Texture"]["Alpha"]..".png",0.25),math.random(101,200))

	local id2 = lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,solid["Texture"]["Sprite"][1]..".png",solid["Texture"]["Alpha"]..".png",1),math.random(0,100))
	
	local id3 = lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,notsolid["Texture"]["Sprite"][1]..".png",notsolid["Texture"]["Alpha"]..".png",1),math.random(-100,-1))
	
	gs.WorldInfo.Tiles[lib.ToString(x)..","..lib.ToString(y)] = {solid,notsolid,{id1,id2,id3}}
end

function gs.StartGame(GameStartSettings)
	gs.WorldInfo.GameStartSettings = GameStartSettings
	lib.Print("Start Generate world ["..tostring(gs.WorldInfo.GameStartSettings["MapSize"][1]) ..","..tostring(gs.WorldInfo.GameStartSettings["MapSize"][2]) .."] [Tiles="..(gs.WorldInfo.GameStartSettings["MapSize"][1]*gs.WorldInfo.GameStartSettings["MapSize"][2]).."] [Sprites="..(gs.WorldInfo.GameStartSettings["MapSize"][1]*gs.WorldInfo.GameStartSettings["MapSize"][2]*3).."]")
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