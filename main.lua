function love.load()
	lib = require 'woowzlibbary'
	game = require 'gamelibbary'
	gs = require 'gamescripts'
end

function love.update(dt)
	
end

function love.draw()
	gs.StartGame({["MapSize"] = {10,10}})
end