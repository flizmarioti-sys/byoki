Game = {}

materials = {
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
        
    elseif screen_manager == "room_four" then
    	room_four_update()
        
    elseif screen_manager == "room_five" then
    	room_five_update()
        
    elseif screen_manager == "room_six" then
        room_six_update()
    end
    
    --itemlist completion if-else statement
    if item_list.apples ~= 0 and item_list.blueberries ~= 0 and item_list.fire_leak ~= 0 and item_list.red_gem_salt ~= 0 then
    	item_list.complete = true
        
    else item_list.complete = false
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
       days_left = days_left - 1
       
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
        
    elseif screen_manager == "room_four" then
        room_four_draw()
    
    elseif screen_manager == "room_five" then
        room_five_draw()
        
    elseif screen_manager == "room_six" then
    	room_six_draw()    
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
    if screen_manager == "room_four" then
    	if conversation_no > 5 and conversation_no < 14 then
    		love.graphics.setColor(1,1,0, text_transition)
            
        else love.graphics.setColor(1,1,1, text_transition)
        end
    end
    love.graphics.print(msg1, 5, 210)
    love.graphics.print(msg2, 5, 230)
    love.graphics.print(msg3, 5, 250)
    
    --narrator
    love.graphics.setColor(0.6,0.6,0.6)
    love.graphics.print(narrator, 5, 190)
    
    
    end
    love.graphics.print("days left : "..days_left)
    
    love.graphics.setColor(1,1,0)
    love.graphics.print("tips : "..tutorial_msg, 150,0)
    love.graphics.setColor(1,1,1)
    
    
    if days_left == 0 then
        screen_manager = "bad_ending"
        app_manager = "menu"
        scenario = 5
        conversation_no = 0
    end
end

room_one = {
    bad_ending = false
}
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
        materials.four = "apples"
    end
    
    if colliderect(player, mother_rect) and conversation_no <= 1 then
    	talking = true
        
    else talking = false
        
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
        
        materials.one = "red gem stone"
        materials.two = "fire leak"
        materials.three = "apples"
        materials.four = " "
        item_list.blueberries = 1
        
        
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
        game_one.start = false
        conversation_no = 1
        game_one.lives = 15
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

room_three = {
    moveable_box = {x = 410,y = 130,w = 20,h = 20 },
    task = false,
    strange_man = {x = 380,y = 118,w = 32,h = 32}
}
function room_three_update()
    
    if player.x < 0 then
       player.x = 600
       screen_manager = "room_two"
       
   elseif player.x > 600 then
   	player.x = 0
       screen_manager = "room_four"
       conversation_no = 0 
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
   
   --tips
   if conversation_no == 0 then
   	tutorial_msg = "talk to the strange man"
       
   else
       tutorial_msg = "move right"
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
   	msg1 = "idiot, didn't people ever tell you to be careful"
       msg2 = "around strangers. i'm a serial killer"
       msg3 = " "
       option_one = ""
       option_two = "fight"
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


room_four = {
    talked = false
}
function room_four_update()
    
    if room_four.talked == false then
        moon.x , moon.y = 300, 25
    end
    
    
    if player.x < 0 then
       player.x = 600
       screen_manager = "room_three"
       
   elseif player.x > 600 then
       player.x = 0
       screen_manager = "room_five"
       conversation_no = 0 
    end
    
    local messanger_rect = {x = 300, y = 120, w = 20, h = 30}
    if colliderect(messanger_rect, player) and conversation_no < 17 and room_four.talked == false then
    	player.x = 270
        talking = true
        
    else talking = false
    end 
   
   if conversation_no > 16 then
      room_four.talked = true
      tutorial_msg = "move right" 
   end
   
   if conversation_no == 0 then
      tutorial_msg = "???" 
   end
   
   
   narrator = "???" 
    if conversation_no == 0 then
    	msg1 = "hello there...." 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 1 then
    	msg1 = "you probably can't see me.." 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 2 then
    	msg1 = "I'm a suprior being who can move in two dimentions so lowly" 
        msg2 = "beings like you cannot hope to see the likes of me"
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 3 then
    	msg1 = "anyways. I'm a messenger of the creator of this" 
        msg2 = "world"
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 4 then
    	msg1 = "He seems to have taken an interest in a mere speck of" 
        msg2 = "sand"
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 5 then
    	msg1 = "here is what he told me to say to you..." 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 6 then
    	msg1 = "Do you really care for your brother Byoki ? " 
        msg2 = ""
        msg3 = ""
        option_one = "yes"
        option_two = "no"
        
    elseif conversation_no == 7 then
    	msg1 = "why do you act like you care ? " 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 8 then
    	msg1 = "why do you act like this world means anything to" 
        msg2 = "you ?"
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 9 then
    	msg1 = "you treat this as mere game that will be forgotten tommorow" 
        msg2 = "because it is to you ."
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 10 then
    	msg1 = "nothing that happens here is going to affect you. Am i" 
        msg2 = "wrong ?"
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 11 then
    	msg1 = "you came to my world only to escape reality didn't you ?" 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 12 then
    	msg1 = "you have already failed to find happiness do you think going" 
        msg2 = "foward is going to change anything ?....."
        msg3 = "  Don't mistaken this world for yours ."
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 13 then
    	msg1 = "i'll watch your future with interest" 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 14 then
    	msg1 = "quite the words ehh" 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 15 then
    	msg1 = "I wonder what you did for him to say such words" 
        msg2 = ""
        msg3 = ""
        option_one = "next"
        option_two = " "
        
    elseif conversation_no == 16 then
    	msg1 = "He also told me to give you this red gem salt and he also" 
        msg2 = "went out of his way to temporarily stop time for you"
        msg3 = "be thankful"
        option_one = "exit"
        option_two = " "
        
        materials.one = "fire leak"
        materials.two = "apples"
        materials.three = " "
        materials.four = " "
        item_list.red_gem_salt = 1
        
        
    end
    
    
    
end

function room_four_draw()
    --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
   
    
end
  
function room_five_update()
    if player.x < 0 then
       player.x = 600 
       screen_manager = "room_four" 
    end
    if player.x > 600 then
    	player.x = 0
        conversation_no = 0
        screen_manager = "room_six"
    end
    
    local old_man_rect = {x = 400, y = 118, w = 32, h = 32}
    if colliderect(player, old_man_rect) and conversation_no <= 5 and conversation_no ~= 4 then
    	talking = true
        
   else talking = false 
    end
    
    
    
    narrator = "merchant"
    if conversation_no == 0 then
    	msg1 = "hello there young fella. Can i interest you in"
        msg2 = "some items i found on my journey"
        msg3 = ""
        tutorial_msg = "talk to the merchant"
        option_one = "sure thing"
        option_two = "no thanks"
        
    end
    if conversation_no == 1 then
    	msg1 = "it won't come free though. You have to"
        msg2 = "answer my riddle correctly and i'll give"
        msg3 = "you the good version"
        
        option_one = "next"
        option_two = " "
        
    end
    
    if conversation_no == 2 then
    	msg1 = "One breath of help and i grow. One swallow"
        msg2 = "of mercy and I'm gone. What am I ? "
        msg3 = ""
        
        option_one = "A secrete"
        option_two = "Fire"
        
    end
    if conversation_no == 3 then
    	msg1 = "well done. Here are some apples and a fire leak"
        msg2 = "You'll find out whether you got it correct on not"
        msg3 = "when someone eats the apples. Good day"
        
        option_one = "exit"
        option_two = ""
        item_list.apples = 10
        item_list.fire_leak = 10
        item_list.apples_condition = "bad"
        
        materials.one = " "
        materials.two = " "
        materials.three = " "
        materials.four = " "
        
    end
    if conversation_no == 5 then
    	msg1 = "well done. Here are some apples and a fire leak"
        msg2 = "You'll find out whether you got it correct on not"
        msg3 = "when someone eats the apples. Good day"
        tutorial_message = "move right"
        option_one = "exit"
        option_two = ""
        item_list.apples = 10
        item_list.fire_leak = 10
        item_list.apples_condition = "good"
        
        materials.one = " "
        materials.two = " "
        materials.three = " "
        materials.four = " "
        
    end
    
    
end

function room_five_draw()
    
    love.graphics.draw(old_man, 400, 118)
    
    
    --PLAYER GRAPHICS
     love.graphics.setColor(1,1,1)
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
     
    
end


function room_six_update()
   if player.x < 0 then
   	player.x = 600
       screen_manager = "room_five"
       conversation_no = 0
   end
   
   if player.x > 468 then
      player.x = player.x - 1 
   end
   local nurse = {x = 468,y = 118,w = 32,h = 32}
   if colliderect(nurse, player) and conversation_no < 4 then
       talking = true
       
   else talking = false
   end
   
   narrator = "nurse"
   if conversation_no == 0 then
   	tutorial_msg = "talk to the nurse"
       msg1 = "welcome to the sicklands clinic. what would you like us to do for"
       msg2 = "you ?"
       msg3 = " "
       
       option_one = "make a cure"
       option_two = "nothing !"
   end
   
   if conversation_no == 1 then
   	
       msg1 = "okay.. with these materials we can make one"
       msg2 = "alexir. please wait abit as i make it."
       msg3 = " "
       
       option_one = "next"
       option_two = " "
   end
   
   if conversation_no == 2 then
   	
       msg1 = "........almost...done..... "
       msg2 = "3.....2...........1..........."
       msg3 = " "
       
       option_one = "next"
       option_two = " "
   end
   
   if conversation_no == 3 and item_list.complete == true then
       msg1 = "there we go... one alexir. please come back"
       msg2 = "later"
       msg3 = " "
       
       option_one = "finish"
       option_two = " "
      
  elseif conversation_no == 3 and item_list.complete == false then
       msg1 = "you don't have enough ingredients..."
       msg2 = "please come back again when you have enough"
       msg3 = " "
       
       option_one = "exit"
       option_two = " "
       
       
   end
   
   if conversation_no == 4 and item_list.complete == true and item_list.apples_condition == "good" then
   	screen_manager = "true_ending"
       app_manager = "menu"
       scenario = 4
       conversation_no = 0
       transition_inProgress = true
       
   end
   if conversation_no == 4 and item_list.complete == true and item_list.apples_condition == "bad" then
   	screen_manager = "bad_ending"
       app_manager = "menu"
       scenario = 4
       conversation_no = 0       
       transition_inProgress = true
       
   end
   
   

   
    
end

function room_six_draw()
    
    --black backgrounds
    love.graphics.setColor(0,0,0)
    --main building
    love.graphics.rectangle("fill",530, 100, 100, 50)
    --roof
    love.graphics.rectangle("fill", 510, 70,140, 30)
    
    
    love.graphics.setColor(1,1,1)
    --doctor
    love.graphics.draw(woman, 500, 118,0,-1,1)
    
    --CLINIC GRAPHICS
    --main building
    love.graphics.rectangle("line",530, 100, 100, 50)
    --roof
    love.graphics.rectangle("line", 510, 70,140, 30)
    --sign
    love.graphics.print("CLINIC", 550, 75)
    --PLAYER GRAPHICS
    --love.graphics.rectangle("line", player.x, player.y, player.w ,player.h)
    love.graphics.draw(player_animation[player_animation_variables.frame], player.x + player.offset,player.y, 0, player.sx, 1)
    
end
return Game
