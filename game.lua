Game = {}

local materials = {
    one = "",
    two = "",
    three = "",
    four = "",
    five = "",
}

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
        
    elseif screen_manager == "room_three" then
        room_three_update()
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
    
    --MOON LOGIC
    moon.x = moon.x - 0.2
    if moon.x <= 0 then
       moon.x = 800
       moon.y = 200 
       moon.down = false
       moon.up = true
    end
    
    if moon.up == true then
        moon.y = moon.y - 0.2
        
    end
    if moon.down == true then
    	moon.y = moon.y + 0.2
    end
    if moon.y <= 0 then
    	moon.up = false
        moon.down = true
        
    end
end

function Game.game_draw()
    
    love.graphics.setColor(1,1,0.8)
    love.graphics.draw(moon_img, moon.x, moon.y, 0, 3,3)
    
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle("fill", 0, 150, 700, 20)
    
    if screen_manager == "room_one" then
    	room_one_draw()
        
    elseif screen_manager == "room_two" then
    	room_two_draw()
        
    elseif screen_manager == "room_three" then
        room_three_draw()
    end
    
    --BUTTON GRAPHICS
    --LEFT
    love.graphics.rectangle("line", player_control.left.x,player_control.left.y,player_control.left.w,player_control.left.h)
    
    --RIGHT
    love.graphics.rectangle("line",player_control.right.x,player_control.right.y,player_control.right.w,player_control.right.h)
    
    --task 
    love.graphics.print("MATERIALS", 600, 0)
    love.graphics.print(materials.one, 600, 20)
    love.graphics.print(materials.two, 600, 40)
    love.graphics.print(materials.three, 600, 60)
    love.graphics.print(materials.four, 600, 80)
    love.graphics.print(materials.five, 600, 100)
    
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
    
    love.graphics.setColor(1,1,0)
    love.graphics.print(tutorial_msg, 100,0)
    love.graphics.setColor(1,1,1)
end


function room_one_update()
    changing_state = "game"
    if player.x <= 110 then
    	player.x = player.x + 1
    
    elseif player.x >= 650 then
        
        player.x = 0
        screen_manager = "room_two"    
        conversation_no = 0
    end
    
    
    local mother_rect = {x = 110,y = 118, w = 32, h = 32}
    
    --if colliderect(mouse, conversation_option_buttons.one) then
    	
   if conversation_no <= 1 then
      tutorial_msg = "talk to mother"
      
  else
      tutorial_msg = "move right" 
   end     
   -- end
    if text_transition <= 0.2 and text_transition_inProgress == true then
    	conversation_no = conversation_no +  1
        materials.one = "red gem salt"
        materials.two = "fire leak"
        materials.three = "blueberries"
        materials.four = "blue orchid"
        materials.five = "apples"
    end
    
    if colliderect(player, mother_rect) and conversation_no <= 1 then
    	talking = true
        
    else talking = false
        
    end
    
    if colliderect(mouse, conversation_option_buttons.two) and conversation_no == 0 then
    	transition_inProgress = true
    end
    if transition_screen >= 0.8 and changing_state == "game" then
    	screen_manager = "bad_ending"
        app_manager = "menu"
        scenario = 1
    end
    -- text info
    narrator = "byōki's mother"
    if conversation_no == 0 then
    msg1 = "your brother byōki is sick. He needs the coff alexir. You are his"
    msg2 = "last hope .will you go out and look for the materials to craft his"
    msg3 = "cure"
    
    option_one = "yes"
    option_two = "no"
    
    else
    msg1 = "thankyou so much. byōki only has eight days left"
    msg2 = "please hurry come back home safely"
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
    
    if player.x <= 0 then
       player.x = 600
       screen_manager = "room_one"
       transition_two = 0
        
    end
    if player.x >= 605 then
    	screen_manager = "room_three"
        transition_two = 0
        conversation_no = 0
        player.x = 0
    end
    
    
    if conversation_no <= 1 then
      tutorial_msg = "talk to the old man"
      
  else
      tutorial_msg = "move right" 
   end
    local  old_man_rect = {x = 368, y = 118, w = 32, h = 32}
    
    if colliderect(player, old_man_rect) and conversation_no <= 3 then
    	talking = true
        
    else talking = false
    end
    
    --narration text
    narrator = "old man"
    if conversation_no == 0 then
    msg1 = "you look like a kind young lad could you help me sorting these"
    msg2 = "boxes"
    msg3 = "..."
    option_one = "sure"
    option_two = "nah!"
    
    elseif conversation_no == 1 and game_one.win == true then
        msg1 = "how great an old man like me could never imagine finishing"
        msg2 = "sorting all these boxes at that speed. hard workers like you"
        msg3 = "deserve a reward. here are some blueberries from my garden"
        materials.three = "blue orchid"
        materials.four = "apples"
        materials.five = " "
        
        option_two = " "
        option_one = "next"
        
    elseif conversation_no == 1 and game_one.win == false then
    	msg1 = "it seems the task was too hard for you too do. I wonder"
        msg2 = "what this poor old man will do"
        
        option_one = "next"
        option_two = "retry"
    end    
    
    
    if conversation_no == 2 and game_one.win == true then
        msg1 = "just remember that not everyone has good intentions so be"
        msg2 = "careful when you choose who to help. safe trip ! "
        msg3 = ""
        option_one = " "
        option_two = "exit"
        
    elseif conversation_no == 2 and game_one.win == false then
        msg1 = "you must always try you best to help old men like me"
        msg2 = "kids these day"
        
        option_one = " "
        option_two = "exit"
        
    end
    
    

    if text_transition <= 0.2 and conversation_no == 0 then
    	transition_inProgress = true
        
    end
    if text_transition <= 0.3 and conversation_no == 1 then
    	conversation_no = 2
    end
    
    if transition_two > 1 then
       conversation_no = 4
    end
    
    if transition_screen >= 0.8 then
    	app_manager = "mini_game"
        screen_manager = "game_one"
        conversation_no = 1
        game_one.lives = 20
    end
end
    
function room_two_draw()
    
    -- FIRST ENCOUNTER
    love.graphics.setColor(1,1,1)
    love.graphics.draw(old_man, 400, 118,0, -1, 1)
    
    --RANDOM BOXES
    
    love.graphics.setColor(0,0,0)
    love.graphics.rectangle("fill", 430, 130, 20,20)
    love.graphics.rectangle("fill", 450, 130, 20,20)
    love.graphics.rectangle("fill", 440, 110, 20,20)
    
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle("line", 430, 130, 20,20)
    love.graphics.rectangle("line", 450, 130, 20,20)
    love.graphics.rectangle("line", 440, 110, 20,20)
    
     --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
    
end

local room_three = {
    moveable_box = {x = 410,y = 130,w = 20,h = 20 },
    task = false,
    strange_man = {x = 380,y = 118,w = 32,h = 32}
}
function room_three_update()
    
    if player.x < 0 then
       player.x = 600
       screen_manager = "room_two" 
   end
   
   
   if colliderect(player, room_three.strange_man) and conversation_no ~= 1  and conversation_no ~= 4 or conversation_no == 2 then
      talking = true
      
  else talking = false 
   end
   
   --task
   if conversation_no == 1 then
   	room_three.task = true
   end
    
   if colliderect(player, room_three.moveable_box) and room_three.moveable_box.x < 450 and room_three.task == true then
      room_three.moveable_box.x = player.x + 32 
   end
   
   if room_three.moveable_box.x >= 450 and room_three.task == true then
      conversation_no = 2 
   end
   
   
   -- text box
   narrator = "strange man"
   
   if conversation_no == 0 then
      msg1 = "these boxes fell on my leg could you help me"
      msg2 = "moving them"
      msg3 = " "
      option_one = "okay"
      option_two = "no thankyou" 
   end 
   
   if conversation_no == 2 then
   	msg1 = "idiot, did people ever tell you to be careful"
       msg2 = "around strangers. i'm a serial killer"
       msg3 = " "
       option_one = ""
       option_two = "next"
   end
end 

function room_three_draw()
    
    
    --RANDOM BRICKS
    love.graphics.setColor(0,0,0)
    love.graphics.rectangle("fill", 430, 130, 20,20)
    love.graphics.rectangle("fill", 450, 130, 20,20)
    love.graphics.rectangle("fill", 410, 130, 20,20)
    
    
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle("line", 430, 130, 20,20)
    love.graphics.rectangle("line", 450, 130, 20,20)
    love.graphics.rectangle("fill", room_three.moveable_box.x, room_three.moveable_box.y, room_three.moveable_box.w,room_three.moveable_box.h)
    love.graphics.rectangle("line", room_three.moveable_box.x, room_three.moveable_box.y, room_three.moveable_box.w,room_three.moveable_box.h)
    
    --STRANGE MAN
    love.graphics.draw(strange_man, 380, 118)
        
    --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
end

  
return Game