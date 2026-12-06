Game = {}


function Game.game_update()
    if screen_manager == "room_one" then
    	room_one_update()
    end
    
end

function Game.game_draw()
    if screen_manager == "room_one" then
    	room_one_draw()
    end
    
end


function room_one_update()
    
end

function room_one_draw()
    love.graphics.setBackgroundColor(1,1,1)
    
end

return Game