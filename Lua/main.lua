-- The Awake function
-- The one-time setup of your game
function love.load()
	mouseX = 0
    mouseY = 0
    i = 1
    mousePointsX = {}
    mousePointsY = {}
end

-- The Update function
-- Manages your game's state frame-to-frame
function love.update(dt)

	if love.mouse.isDown(1) then
        local x, y = love.mouse.getPosition()
        mouseX = x
        mouseY = y

        mousePointsX[i] = mouseX
        mousePointsY[i] = mouseY
        i = i + 1


    end

end

-- The Render function
-- Render the current game state on screen
function love.draw()
    for i, point in ipairs(mousePointsX) do
	    love.graphics.points(mousePointsX[i], mousePointsY[i])
        love.graphics.print(i)
    end
end