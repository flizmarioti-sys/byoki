Game = {}

player_control = {
    left = {x = 20, y = 200, w = 60, h = 40},
    right = {x = 120, y = 200, w = 60, h = 40}
}

conversation_option_buttons = {
    one = {x = 400,y = 200,w = 100,h = 40},
    two = {x = 400,y = 240,w = 100,h = 40},

}

function Game.game_update()
    if screen_manager == "room_one" then
    	room_one_update()
        
    elseif screen_manager == "room_two" then
    	room_two_update()
    end
    
    --PLAYER MOVEMENT LOGIC
    if love.keyboard.isDown("d") or colliderect(mouse, player_control.right) or love.keyboard.isDown("right") then
    	player.x = player.x + 1
        player.offset = 0
        player.sx = 1
        player.right = true
    else
    	player.right = false
    end    
    if love.keyboard.isDown("a") or colliderect(mouse, player_control.left) or love.keyboard.isDown("left") then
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
    if     player_animation_variables.timer >= 15 then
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
    love.graphics.rectangle("fill", 0, 150, 700, 20)
    
    if screen_manager == "room_one" then
    	room_one_draw()
        
    elseif screen_manager == "room_two" then
    	room_two_draw()
    end
    
    --BUTTON GRAPHICS
    --LEFT
    love.graphics.rectangle("line", player_control.left.x,player_control.left.y,player_control.left.w,player_control.left.h)
    
    --RIGHT
    love.graphics.rectangle("line",player_control.right.x,player_control.right.y,player_control.right.w,player_control.right.h)
    
    
    --TEXT BOX GRAPHICS
    if talking == true and conversation_no == 0 then
    --black_bg
    love.graphics.setColor(0,0,0)
    love.graphics.rectangle('fill', 0, 185, 400, 100)
    --outline
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('line', 0, 185, 400, 100)
    
    --options
    love.graphics.rectangle('line', 400, 200, 100, 40)
    love.graphics.rectangle('line', 400, 240, 100, 40)
    --text
    love.graphics.print(msg1, 5, 210)
    love.graphics.print(msg2, 5, 230)
    love.graphics.print(msg3, 5, 250)
    
    --narrator
    love.graphics.setColor(0.6,0.6,0.6)
    love.graphics.print(narrator, 5, 190)
    
    end
    
end


function room_one_update()
    if player.x <= 110 then
    	player.x = player.x + 1
    
    elseif player.x >= 650 then
        
        player.x = 0
        screen_manager = "room_two"    
    end
    
    
    local mother_rect = {x = 110,y = 118, w = 32, h = 32}
    
    if colliderect(mouse, conversation_option_buttons.one) then
    	coversation_no = 1
        
    end
    if colliderect(player, mother_rect) then
    	talking = true
        
    else talking = false
        conversation_no = 0
    end
    
    narrator = "byoki's mother"
    msg1 = "your brother is sick. He needs the coff alexir. You are his last"
    msg2 = "hope please come back home safely"
    msg3 = ""
end

function room_one_draw()
    love.graphics.setBackgroundColor(0,0,0)
    
    
    --BYOKI"S HOUSE
    --main body
    love.graphics.rectangle("line", 10, 90, 100, 60)
    --roof
    love.graphics.rectangle("line", 0, 70, 120, 20)
    
    --BYOKI'S MOTHER
    love.graphics.draw(woman, 110, 118)
    
    --PLAYER GRAPHICS
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
end


function room_two_update()
    if player.x <= 0 then
       player.x = 600
       screen_manager = "room_one" 
    end
    
end
    
function room_two_draw()
     --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
    
end    
return Game