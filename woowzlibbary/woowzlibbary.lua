local lib = {}

function lib.InstallLibbary(spritepath,shaderpath)
	lib.Settings.PathSprite = spritepath
	lib.Settings.PathShader = shaderpath
	lib.Settings.PixelSize = lib.Settings.ObjSizes/20
	lib.Settings.Pixel = ((50/20)*0.08)/2
end

lib.Version = "0.0.3A"

lib.Keyboard = {}

lib.Mouse = {}

lib.Mouse.Pressed = {}

function love.mousepressed(x,y,b)
	lib.Mouse.Pressed[b] = true
end

function love.mousereleased(x,y,b)
	lib.Mouse.Pressed[b] = false
end

love.keypressed = function(key)
	lib.Keyboard[key] = true
end

love.keyreleased = function(key)
	lib.Keyboard[key] = false
end

lib.Draw = {}

function lib.DrawAll()
	local newdraw = {}
	local layertable = {}
	for id, draw in pairs(lib.Draw) do
		table.insert(layertable,draw[1]["Layer"].."-"..id)
		newdraw[draw[1]["Layer"].."-"..id] = draw
	end
	table.sort(layertable)
	for _,layer in pairs(layertable) do
		local draw = newdraw[layer]
		love.graphics.push()
		--love.graphics.scale(lib.Settings.CameraZoom,lib.Settings.CameraZoom)
		--local t,t1 = love.graphics.scale()
		--print(t,t1)
		love.graphics.translate(lib.Settings.CameraPosition[1],lib.Settings.CameraPosition[2])
		
		if draw[1]["Color"] ~= nil then
			love.graphics.setColor(draw[1]["Color"][1],draw[1]["Color"][2],draw[1]["Color"][3])
		end
		
		if draw[1]["Scale"] ~= nil then
			love.graphics.scale(draw[1]["Scale"][1],draw[1]["Scale"][2])
		end
		
		if draw[1]["Shader"] ~= nil then
			love.graphics.setShader(draw[1]["Shader"])
		end
		
		if draw[1]["Type"] == lib.Enum.DrawObjectType.Draw then
			love.graphics.draw(draw[2][1],draw[2][2],draw[2][3],0,lib.Settings.PixelSize,lib.Settings.PixelSize,0,0,0,0)
		elseif draw[1]["Type"] == lib.Enum.DrawObjectType.Polygon then
			love.graphics.polygon(draw[2][1],draw[2][2])
		end
		love.graphics.pop()
	end
end

lib.Settings = {
	ObjSizes = 30,
	PixelSize = 0,
	Pixel = 0,
	CameraPosition = {0,0},
	CameraZoom = 1,
	PathSprite = "",
	PathShader = "",
	ID = 1
}

function lib.ID()
	local id = lib.Settings.ID
	lib.Settings.ID = lib.Settings.ID + 1
	return lib.ToString(id)
end

lib.Enum = {
	DrawObjectType = {Polygon = 1,Draw = 2},
	PrintType = {Default = 1,Warning = 2,Error = 3} --Тип сообщения
}

lib.Code = {}

function lib.Code.TableMultiply(t,i)
	local result = {}
	for _, j in pairs(t) do
		table.insert(result,j*i)
	end
	return result
end

function WorldToScreen(wx,wy)
	local x = wx*lib.Settings.CameraZoom+lib.Settings.CameraPosition[1]
	local y = wy*lib.Settings.CameraZoom+lib.Settings.CameraPosition[2]
	return x,y
end
function ScreenToWorld(sx,sy)
	local x = (sx-lib.Settings.CameraPosition[1])/lib.Settings.CameraZoom
	local y = (sy-lib.Settings.CameraPosition[2])/lib.Settings.CameraZoom
	return x,y
end

function lib.MouseWorldPosition()
	local mx,my = love.mouse.getPosition()
	local x,y = ScreenToWorld(mx,my) --ПОФИКСИТЬ ЭТО ВСЁ!!!
	return x/32+1,y/32+1
end

------------------------------------------------------------------------------------------
lib.Load = {}

function lib.Load.Sprite(path)
	local sprite = love.graphics.newImage(lib.Settings.PathSprite.."/"..path)
	sprite:setFilter("linear","nearest")
	return sprite
end

function lib.Load.Shader(path)
	local shader = love.graphics.newShader(lib.Settings.PathShader.."/"..path)
	return shader
end

------------------------------------------------------------------------------------------

function lib.DrawSprite(x,y,sprite,size,shader,layer,id) --Нарисовать спрайт
	if id == nil then
		id = lib.ID()
	end
	if size ~= nil then
		size = lib.Code.TableMultiply(size,lib.Settings.PixelSize)
	end
	if layer == nil then layer = "0" end
	lib.Draw[id] = {{["Type"] = lib.Enum.DrawObjectType.Draw,["Layer"] = layer,["Scale"] = size, ["Shader"] = shader},{sprite,x*lib.Settings.ObjSizes,y*lib.Settings.ObjSizes}}
	return id
end

function lib.DrawPolygon(polygons,color,shader) --Нарисовать полигон
	polygons = lib.Code.TableMultiply(polygons,lib.Settings.ObjSizes)
	lib.Draw[lib.ID()] = {{["Type"] = lib.Enum.DrawObjectType.Polygon, ["Color"] = color, ["Shader"] = shader},{"fill",polygons}}
end

function lib.DrawQuad(x,y,color,size,shader) --Нарисовать квадрат
	if size == nil then size = 1 end
	lib.DrawPolygon({(x-1)*size,(y-1)*size, x*size,(y-1)*size, x*size,y*size, (x-1)*size,y*size},color,shader)
end

------------------------------------------------------------------------------------------

function lib.StringEmpty(str)
	return (str == nil or str == "")
end

function lib.ToString(object) --Конвертировать объект в строку
	if object == nil then return "" end
	return tostring(object)
end

function lib.FullPrint(trinttype,message,message1,message2,message3,message4,message5,message6,message7,message8,message9,message10,message11,message12,message13,message14,message15,message16) --Отправить сообщение в консоль и логи
	local z,z1,z2,z3,z4,z5,z6,z7,z8,z9,z10,z11,z12,z13,z14,z15 = "","","","","","","","","","","","","","","",""
	local m = lib.ToString(message)
	local m1 = lib.ToString(message1)
	local m2 = lib.ToString(message2)
	local m3 = lib.ToString(message3)
	local m4 = lib.ToString(message4)
	local m5 = lib.ToString(message5)
	local m6 = lib.ToString(message6)
	local m7 = lib.ToString(message7)
	local m8 = lib.ToString(message8)
	local m9 = lib.ToString(message9)
	local m10 = lib.ToString(message10)
	local m11 = lib.ToString(message11)
	local m12 = lib.ToString(message12) 
	local m13 = lib.ToString(message13)
	local m14 = lib.ToString(message14)
	local m15 = lib.ToString(message15)
	local m16 = lib.ToString(message16)
	if not lib.StringEmpty(m1) then z = " ; " end
	if not lib.StringEmpty(m2) then z1 = " ; " end
	if not lib.StringEmpty(m3) then z2 = " ; " end
	if not lib.StringEmpty(m4) then z3 = " ; " end
	if not lib.StringEmpty(m5) then z4 = " ; " end
	if not lib.StringEmpty(m6) then z5 = " ; " end
	if not lib.StringEmpty(m7) then z6 = " ; " end
	if not lib.StringEmpty(m8) then z7 = " ; " end
	if not lib.StringEmpty(m9) then z8 = " ; " end
	if not lib.StringEmpty(m10) then z9 = " ; " end
	if not lib.StringEmpty(m11) then z10 = " ; " end
	if not lib.StringEmpty(m12) then z11 = " ; " end
	if not lib.StringEmpty(m13) then z12 = " ; " end
	if not lib.StringEmpty(m14) then z13 = " ; " end
	if not lib.StringEmpty(m15) then z14 = " ; " end
	if not lib.StringEmpty(m16) then z15 = " ; " end
	
	local result = m..z..m1..z1..m2..z2..m3..z3..m4..z4..m5..z5..m6..z6..m7..z7..m8..z8..m9..z9..m10..z10..m11..z11..m12..z12..m13..z13..m14..z14..m15..z15..m16
	print("["..tostring(os.date('*t').hour)..":"..tostring(os.date('*t').min)..":"..tostring(os.date('*t').sec).."] "..result)
end

function lib.Print(message,message1,message2,message3,message4,message5,message6,message7,message8,message9,message10,message11,message12,message13,message14,message15,message16) --Отправить сообщение
	lib.FullPrint(lib.Enum.PrintType.Default,message,message1,message2,message3,message4,message5,message6,message7,message8,message9,message10,message11,message12,message13,message14,message15,message16)
end

return lib