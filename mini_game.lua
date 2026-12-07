local Mini = {}

--variables for the first mini game

game_one = {
    object_one = {x = 325, y = -50, w = 50, h = 50, empty = false},
    object_two = {x = 325, y = -50, w = 50, h = 50},
    box = {x = 300, y = 200, w = 100, h = 100},
    box_no = 1,
    start = false,
    choice = love.math.random(1,2),
    boxes = 0,
    lives = 15,
    won = false
}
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
    if game_one.start == true then
        if game_one.choice == 1 then
        	game_one.object_one.y = game_one.object_one.y + 5
        
        else
            game_one.object_two.y = game_one.object_two.y + 5    
        end
    end
    
    if colliderect(game_one.box, game_one.object_one) and game_one.box_no == 2 then
    	game_one.object_one.y = -100
        game_one.boxes = game_one.boxes + 1 
        game_one.choice = love.math.random(1,2)
        
    end
    if colliderect(game_one.box, game_one.object_one) and game_one.box_no == 1 then
    	game_one.object_one.y = -100 
        game_one.choice = love.math.random(1,2)
        game_one.lives = game_one.lives - 1
        
    end
    
    if colliderect(game_one.box, game_one.object_two) and game_one.box_no == 1 then
    	game_one.object_two.y = -100
        game_one.boxes = game_one.boxes + 1
        game_one.choice = love.math.random(1,2)
         
        
    end
    if colliderect(game_one.box, game_one.object_two) and game_one.box_no == 2 then
    	game_one.object_two.y = -100
        game_one.lives = game_one.lives - 1 
        game_one.choice = love.math.random(1,2) 
        
    end
    
    if game_one.boxes == 15 or game_one.lives <= 0 then
    	transition_inProgress = true
        
    end
    if transition_screen >= 0.8 and game_one.boxes == 15 then
    	transition_inProgress = false
        game_one.boxes = 0
        game_one.win = true
        app_manager = "game"
        screen_manager = "room_two" 
    end 
    
    if transition_screen >= 0.8 and game_one.boxes < 15 then
    	transition_inProgress = false
        game_one.boxes = 0
        game_one.win = false
        app_manager = "game"
        screen_manager = "room_two" 
    end
    

end

function game_one_draw()
    love.graphics.setColor(1,1,1,1)
    
    if game_one.box_no == 1 then
    love.graphics.rectangle("fill", game_one.box.x,game_one.box.y,game_one.box.w,game_one.box.h)
    else
    love.graphics.rectangle("line", game_one.box.x,game_one.box.y,game_one.box.w,game_one.box.h)
    end
    
    love.graphics.setColor(1,1,1)
    
    love.graphics.rectangle("line", game_one.object_one.x,game_one.object_one.y,game_one.object_one.w,game_one.object_one.h)
    love.graphics.rectangle("fill", game_one.object_two.x,game_one.object_two.y,game_one.object_two.w,game_one.object_two.h)
    
    love.graphics.print("boxes"..game_one.boxes.." / 150")
    love.graphics.print("chances"..game_one.lives.." / 15", 0, 20)
    
    if game_one.start == false then
    love.graphics.print("tap the box to start", 250, 130,0,2,2)
    end
    
    love.graphics.setColor(1,0,0)
    love.graphics.print("<", 0, 40, 0, 2,2)
    
    
    
end

return Mini