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
    
    --TEXT TRANSITION LOGIC
    if text_transition_inProgress == true then
    	text_transition = text_transition - 0.1
        
    end
    if text_transition <= 0.1 and text_transition_inProgress == true then
    	text_transition_inProgress = false
    end
    if text_transition_inProgress == false and text_transition <= 0.9 then
    	text_transition = text_transition + 0.1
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
    if talking == true then
    --black_bg
    love.graphics.setColor(0,0,0)
    love.graphics.rectangle('fill', 0, 185, 400, 100)
    --outline
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('line', 0, 185, 400, 100)
    
    
    love.graphics.setColor(1,1,1, text_transition)
    --options
    love.graphics.rectangle('line', 400, 200, 100, 40)
    love.graphics.print(option_one, 405, 205)
    
    love.graphics.rectangle('line', 400, 240, 100, 40)
    love.graphics.print(option_two, 405, 245)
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
        conversation_no = 0
    end
    
    
    local mother_rect = {x = 110,y = 118, w = 32, h = 32}
    
    if colliderect(mouse, conversation_option_buttons.one) then
    	text_transition_inProgress = true
        
    end
    if text_transition <= 0.2 and text_transition_inProgress == true then
    	conversation_no = conversation_no +  1
    end
    
    if colliderect(player, mother_rect) and conversation_no <= 1 then
    	talking = true
        
    else talking = false
        
    end
    
    if colliderect(mouse, conversation_option_buttons.two) and conversation_no == 0 then
    	transition_inProgress = true
    end
    if transition_screen >= 0.8 then
    	screen_manager = "bad_ending"
        app_manager = "menu"
        scenario = 1
    end
    -- text info
    narrator = "byoki's mother"
    if conversation_no == 0 then
    msg1 = "your brother byōki is sick. He needs the coff alexir. You are his"
    msg2 = "last hope .will you go out and look for the materials to craft his"
    msg3 = "cure"
    
    option_one = "yes"
    option_two = "no"
    
    else
    msg1 = "thankyou so much what could i do without you"
    msg2 = "please come back home safely"
    msg3 = ""
    
    option_one = "exit"
    option_two = ""    
    end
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
    
    local  old_man_rect = {x = 368, y = 118, w = 32, h = 32}
    
    if colliderect(player, old_man_rect) then
    	talking = true
        
    else talking = false
    end
    
    --narration text
    narrator = "old man"
    if conversation_no == 0 then
    msg1 = "you look like a kind young lad could you help me sorting these"
    msg2 = "boxes"
    msg3 = "..."
    
    end
    
    if player.x <= 0 then
       player.x = 600
       screen_manager = "room_one" 
    end
    
    if colliderect(mouse, conversation_option_buttons.one) and conversation_no == 0 then
    	text_transition_inProgress = true
    end
    if text_transition <= 0.2 then
    	transition_inProgress = true
    end
    
    if transition_screen >= 0.8 then
    	app_manager = "mini_game"
        screen_manager = "game_one"
        conversation_no = 1
    end
end
    
function room_two_draw()
    
    -- FIRST ENCOUNTER
    love.graphics.setColor(1,1,1)
    love.graphics.draw(old_man, 400, 118,0, -1, 1)
    
    --RANDOM BOXES
    love.graphics.rectangle("line", 430, 130, 20,20)
    love.graphics.rectangle("line", 450, 130, 20,20)
    love.graphics.rectangle("line", 440, 110, 20,20)
    
     --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
    
end    
return Game