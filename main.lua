function love.load()
	lib = require 'woowzlibbary/woowzlibbary'
	lib.InstallLibbary("resources/sprites","resources/shaders")
	game = require 'gamelibbary'
	gs = require 'gamescripts'
	gs.Install()
	love.window.setMode(800,600)
	gs.StartGame({["MapSize"] = {10,10}})
end

function love.draw()
	lib.DrawAll()
end

function love.update(dt)
	gs.Movement(dt*66)
	gs.PlayerMovement(dt*66)
	love.window.setTitle("GAME! ("..tostring(love.timer.getFPS()).." FPS)")
end

function love.quit()

end