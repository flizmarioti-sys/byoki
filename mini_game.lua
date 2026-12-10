local Mini = {}

--variables for the first mini game

game_one = {
    object_one = {x = 900, y = 120, w = 50, h = 50, empty = false},
    object_two = {x = 900, y = 120, w = 50, h = 50},
    box = {x = 200, y = 100, w = 100, h = 100},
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
        
    elseif screen_manager == "game_two" then
    	game_two_update()
    end
    
end

function Mini.mini_game_draw()
    if screen_manager == "game_one" then
    	game_one_draw()
        
    elseif screen_manager == "game_two" then
    	game_two_draw()
    end
end

function game_one_update()
    if game_one.start == true then
        if game_one.choice == 1 then
        	game_one.object_one.x = game_one.object_one.x - 10
        
        else
            game_one.object_two.x = game_one.object_two.x - 10    
        end
        
    end
    
    if colliderect(game_one.box, game_one.object_one) and game_one.box_no == 2 then
    	game_one.object_one.x = 900
        game_one.boxes = game_one.boxes + 1 
        game_one.choice = love.math.random(1,2)
        
    end
    if colliderect(game_one.box, game_one.object_one) and game_one.box_no == 1 then
    	game_one.object_one.x = 900 
        game_one.choice = love.math.random(1,2)
        game_one.lives = game_one.lives - 1
        
    end
    
    if colliderect(game_one.box, game_one.object_two) and game_one.box_no == 1 then
    	game_one.object_two.x = 900
        game_one.boxes = game_one.boxes + 1
        game_one.choice = love.math.random(1,2)
         
        
    end
    if colliderect(game_one.box, game_one.object_two) and game_one.box_no == 2 then
    	game_one.object_two.x = 900
        game_one.lives = game_one.lives - 1 
        game_one.choice = love.math.random(1,2) 
        
    end
    
    if game_one.boxes == 75 or game_one.lives <= 0 then
    	transition_inProgress = true
        
    end
    if transition_screen >= 0.8 and game_one.boxes == 75 then
    	transition_inProgress = false
        game_one.boxes = 0
        game_one.win = true
        app_manager = "game"
        screen_manager = "room_two" 
    end 
    
    if transition_screen >= 0.8 and game_one.boxes < 75 and game_one.lives <= 0 then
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
    
    love.graphics.print("boxes"..game_one.boxes.." / 75")
    love.graphics.print("chances"..game_one.lives.." / 15", 0, 20)
    
    if game_one.start == false then
    love.graphics.print("tap the box to start",100, 50,0,2,2)
    end
    
    love.graphics.rectangle("line", 0,50, 1000, 150)
    
    love.graphics.setColor(1,0,0)
    love.graphics.print("<", 0, 40, 0, 2,2)
    
    
    
end

game_two = {
    attack_button = {x = 250,y = 230,w = 75,h = 75},
    green_line = {x = 200, y = 200, w = 10, h = 30, left = false , right = true},
    red_line = {x = 280, y = 200, w = 10, h = 30},
    enemy_health = 2,
    player_health = 4
}
function game_two_update()
    if game_two.green_line.left == true then
        game_two.green_line.x = game_two.green_line.x - 15
        
    elseif game_two.green_line.right == true then
        game_two.green_line.x = game_two.green_line.x + 15
    end
    
    if game_two.green_line.x >= 500 then
    	game_two.green_line.left = true
        game_two.green_line.right = false
    end 
    if game_two.green_line.x <= 100 then
       game_two.green_line.left = false
       game_two.green_line.right = true 
    end
   
   if game_two.player_health == 0 then
   	transition_inProgress = true
       app_manager = "menu"
       screen_manager = "bad_ending"
       scenario = 2
   end 
   
   if game_two.enemy_health == 0 then
      transition_inProgress = true
      app_manager = "menu"
      screen_manager = "true_ending"
      scenario = 10 
   end
end

function game_two_draw()
    
    
    --strange man graphics
    love.graphics.draw(strange_man_fight, 250, 0, 0, 2, 2)
    
    
    --graphics necessary for the fight
    -- the red line
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", 280, 200, 10, 30)
    
    --the green line
    love.graphics.setColor(0,1,0)
    love.graphics.rectangle("fill", game_two.green_line.x,game_two.green_line.y,game_two.green_line.w,game_two.green_line.h)
    
    -- the long rectangle
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle("line", 100, 200, 400, 30)
    
    -- the attack button
    love.graphics.rectangle("line", 250, 230, 75, 75)
    love.graphics.print("attack", 265, 255)
    
    love.graphics.print("your health"..game_two.player_health.." / 4", 0,10)
    love.graphics.print("enemy health"..game_two.enemy_health.." / 2", 500,10)
    love.graphics.print("enemy level : ???", 500,30)
    
end

return Mini
