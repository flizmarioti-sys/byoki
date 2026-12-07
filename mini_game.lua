local Mini = {}


function Mini.mini_game_update()
    if screen_manager == "game_one" then
    	game_one_update()
        
    end
    
end

function Mini.mini_game_draw()
    if screen_manager == "game_one" then
    	game_one_draw()
    end
end

function game_one_update()
    
end

function game_one_draw()
    love.graphics.setColor(1,1,1)
    
    love.graphics.rectangle("line", 100, 200, 200, 40)
    love.graphics.rectangle("line", 300, 200, 200, 40)
end

return Mini