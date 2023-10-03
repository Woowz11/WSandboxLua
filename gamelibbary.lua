local lib = require 'woowzlibbary/woowzlibbary'
local data = require 'gamedata'

local game = {}

game.data = data

function game.GetTileInfo(solid,name)
	local s = "NotSolid"
	if solid == true then
		s = "Solid"
	end
	return data.Tiles[s][name]
end

function game.GetTileFromPos(x,y,notsolid)
	x = math.floor(x)
	y = math.floor(y)
	local pos = tostring(x)..","..tostring(y)
	local tile = gs.WorldInfo.Tiles[pos]
	local s = 1
	if notsolid then s = 2 end
	if tile ~= nil then
		return tile[s], tile[3]
	else
		return nil
	end
end

function game.SetTile(x,y,tile,notupd)
	if (x<=0) or (y<=0) or (x>=gs.WorldInfo.GameStartSettings["MapSize"][1]) or (y>=gs.WorldInfo.GameStartSettings["MapSize"][2]) then return end
	x = math.floor(x)
	y = math.floor(y)
	local oldtile, draws = game.GetTileFromPos(x,y,tile["Solid"])
	if oldtile == nil then return end
	if tile["Solid"] then
		lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,tile["Texture"]["Sprite"][1]..".png",tile["Texture"]["Alpha"]..".png",1),nil,draws[2])
		gs.WorldInfo.Tiles[tostring(x)..","..tostring(y)] = {tile,gs.WorldInfo.Tiles[tostring(x)..","..tostring(y)][2],{draws[1],draws[2],draws[3]}}
	else
		lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,tile["Texture"]["Sprite"][1]..".png",tile["Texture"]["Alpha"]..".png",0.25),nil,draws[1])
	
		lib.DrawSprite(x-(1+x*(lib.Settings.Pixel*2)),y-(1+(y*(lib.Settings.Pixel*2))),lib.Load.Sprite("base.png"),{1,1},gs.CreateTileShader(x,y,tile["Texture"]["Sprite"][1]..".png",tile["Texture"]["Alpha"]..".png",1),nil,draws[3])
		gs.WorldInfo.Tiles[tostring(x)..","..tostring(y)] = {gs.WorldInfo.Tiles[tostring(x)..","..tostring(y)][1],tile,{draws[1],draws[2],draws[3]}}
	end
	if notupd ~= true then
		game.UpdateTile(x,y)
	end
end

function game.ReplaceTile(x,y,oldx,oldy,solid)
	local tile1, tile2 = game.GetTileFromPos(x,y,not solid)["ID"], game.GetTileFromPos(oldx,oldy,not solid)["ID"]
	game.SetTile(x,y,game.GetTileInfo(solid,tile2),true)
	game.SetTile(oldx,oldy,game.GetTileInfo(solid,tile1),true)
	game.UpdateTile(x,y)
	game.UpdateTile(oldx,oldy)
end

function game.UpdateTile(x,y)
	if (x<=0) or (y<=0) or (x>=gs.WorldInfo.GameStartSettings["MapSize"][1]) or (y>=gs.WorldInfo.GameStartSettings["MapSize"][2]) then return end
	game.PhysicTile(x,y)
	game.PhysicTile(x+1,y)
	game.PhysicTile(x-1,y)
	game.PhysicTile(x,y+1)
	
	game.PhysicTile(x+1,y+1)
	game.PhysicTile(x-1,y+1)
	game.PhysicTile(x+1,y-1)
	game.PhysicTile(x-1,y-1)
end

function game.PhysicTile(x,y)
	if (x<=0) or (y<=0) or (x>=gs.WorldInfo.GameStartSettings["MapSize"][1]) or (y>=gs.WorldInfo.GameStartSettings["MapSize"][2]) then return end
	local tile_s = game.GetTileFromPos(x,y,false)
	local tile_ns = game.GetTileFromPos(x,y,true)
	
	local function limity(y2)
		if y2 <= 0 then return 0 end
		if y2 >= gs.WorldInfo.GameStartSettings["MapSize"][2] then return gs.WorldInfo.GameStartSettings["MapSize"][2] end
		return y2
	end
	
	local function limitx(x2)
		if (x<0) or (y<0) or (x>gs.WorldInfo.GameStartSettings["MapSize"][1]) or (x>gs.WorldInfo.GameStartSettings["MapSize"][1]) then return end
		return x2
	end
	
	local function physic(tile)
		if tile == nil then return end
		if tile["Physic"] ~= "none" then
			local newx,newy = x,y
			local p = tile["Physic"]
			if p == "ground" then
				newy = limity(newy+1)
			end

			if newx ~= x or newy ~= y then
				game.ReplaceTile(x,y,newx,newy,tile["Solid"])
			end
		end
	end
	physic(tile_s)
	--physic(tile_ns)
end

return game