Game = {}


function Game.game_update()
    if screen_manager == "room_one" then
    	room_one_update()
    end
    
    --PLAYER MOVEMENT LOGIC
    if love.keyboard.isDown("d") then
    	player.x = player.x + 1
        player.offset = 0
        player.sx = 1
        player.right = true
    else
    	player.right = false
    end    
    if love.keyboard.isDown("a") then
    	player.x = player.x - 1
        player.offset = 32
        player.sx = -1
        player.left = true
       
   else
       player.left = false
    end
    
    if player.right == false and player.left == false then
    	player.walking = false
        
    else player.walking = true
    end
    
    
    --PLAYER ANIMATION LOGIC
    if player.walking == true then
    player_animation_variables.timer = player_animation_variables.timer + 1
    if     player_animation_variables.timer >= 10 then
    	    player_animation_variables.timer = 0
                player_animation_variables.frame =  player_animation_variables.frame + 1 
    end
    if player_animation_variables.frame >= 5 then
    	player_animation_variables.frame = 1
    end
    
    else
        player_animation_variables.frame = 1
        player_animation_variables.timer = 0
        
    end
end

function Game.game_draw()
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('fill', 0, 150, 700, 20)
    
    if screen_manager == "room_one" then
    	room_one_draw()
    end
    
end


function room_one_update()
    if player.x <= 0 then
    	player.x = player.x + 1
        
    end
    
end

function room_one_draw()
    love.graphics.setBackgroundColor(0,0,0)
    
    
    --PLAYER GRAPHICS
    love.graphics.rectangle('line', player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
end

return Game