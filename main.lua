--player variables
player = {x = 200, y = 120,w = 32, h = 32, sx = 1, offset = 0, walking = false, left = false, right = false}
player_animation = {}
player_animation_variables = {timer = 0, frame = 1}

--moon variables
moon = {x = 600, y = 200, up = true, down = false}


--items that are suppossed to be collected throughout the game
item_list = {
    red_gem_salt = 0,
    apples = 0,
    blueberries = 0 ,
    fire_leak = 0,
    apples_condition = " ",
    complete = false 
}

days_left = 8
--mouse variables
mouse = {x = 0, y = 0, w = 20, h = 20}
mouse_pressed = false

--text variables
msg1 = ''
msg2 = ''
msg3 = ''
conversation_no = 0
talking = false
narrator = ""
option_one = ""
option_two = ""
text_transition = 1
text_transition_inProgress = false
transition_two = 0

-- screen transition
transition_screen = 0
transition_inProgress = false

--ending scenarios variables
scenario = 4
--connecting all the code and stuff
local game = require("game")
local menu = require("menu")
local mini_game = require("mini_game")

screen_manager = "main_menu"
app_manager = "menu"
changing_state = "menu"

tutorial_msg = ""
--function that handles collision
function colliderect(obj1, obj2)
    return obj1.x < obj2.x + obj2.w and obj2.x < obj1.x + obj1.w
        and obj1.y < obj2.y + obj2.h and obj2.y < obj1.y + obj1.h
end


function love.load()
    --PLAYER ANIMATION IMAGES
    player_img1 = love.graphics.newImage("player_img1.png")
    player_img2 = love.graphics.newImage("player_img2.png")
    player_img3 = love.graphics.newImage("player_img3.png")
    
    --ADDING THE IMAGES TO A TABLE
    table.insert(player_animation, player_img1)
    table.insert(player_animation, player_img2)
    table.insert(player_animation, player_img1)
    table.insert(player_animation, player_img3)
    
    --LOADING OTHER CHARACTERS
    woman = love.graphics.newImage("woman.png")
    
    old_man = love.graphics.newImage("old_man.png")
    
    strange_man = love.graphics.newImage("strange_man.png")
    strange_man_fight = love.graphics.newImage("strange_man_fight.png")
    
    
    moon_img = love.graphics.newImage("moon.png")
    
    
    --FINAL CUTSCENE IMAGES
    final_cut1 = love.graphics.newImage("final_cut.png")
    final_cut2 = love.graphics.newImage("final_cut2.png")
    final_cut3 = love.graphics.newImage("final_cut3.png")
    final_cut4 = love.graphics.newImage("final_cut4.png")

end

function love.update()
    if app_manager == "game" then
    	game.game_update()
        
    elseif app_manager == "menu" then
        menu.menu_update()
        
    elseif app_manager == "mini_game" then
        mini_game.mini_game_update()
    	
    end
    
    if mouse_pressed == true then
    mouse.x, mouse.y = love.mouse.getPosition()
    
    else mouse.x, mouse.y = 0, 0
    end
    
    if transition_inProgress == true then
    	transition_screen = transition_screen + 0.05
    end
    if transition_screen >= 0.9 and transition_inProgress == true then
        transition_inProgress = false
    end
    if transition_inProgress == false and transition_screen > 0.1 then
       transition_screen = transition_screen - 0.05 
    end
end

function love.draw()
    
    love.graphics.setBackgroundColor(0,0,0)
    
    if app_manager == "game" then
    	game.game_draw()
        
    elseif app_manager == "menu" then
        menu.menu_draw()
        
    elseif app_manager == "mini_game" then
    	mini_game.mini_game_draw()
    end
    
    love.graphics.setColor(1,1,1,transition_screen)
    love.graphics.rectangle("fill", 0, 0, 700, 400)
    love.graphics.setColor(1,1,1)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end


local function isHovered(px, py, btn)
    return px >= btn.x and px <= btn.x + btn.w and
           py >= btn.y and py <= btn.y + btn.h
end

function love.mousepressed(x, y, mousebutton, isTouch)
   if mousebutton == 1 then
   	mouse_pressed = true
   end
       if screen_manager == "room_two" or screen_manager == "room_one" then
       if isHovered(x, y , conversation_option_buttons.one) then
          text_transition_inProgress = true 
       end
        end
        
        
        if screen_manager == "room_one" then
        	if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 0 then
          transition_inProgress = true
          screen_manager = "bad_ending"
          app_manager = "menu"
          scenario = 1
       end
        end
       
       --ROOM TWO BUTTONS
       if isHovered(x, y , conversation_option_buttons.two) and screen_manager == "room_two" and conversation_no ~= 1 then
          transition_two = 5
       end
       if isHovered(x, y , conversation_option_buttons.two) and screen_manager == "room_two" and game_one.win == false and conversation_no == 1 then
          transition_inProgress = true
       end
       
       
       --FIRST MINI GAME BUTTONS
       if  isHovered(x, y , game_one.box) and game_one.box_no == 1 then
          game_one.box_no = 2
          game_one.start = true
          
      elseif isHovered(x, y , game_one.box) and game_one.box_no == 2 then
          game_one.box_no = 1 
       end 
   
    --PLAY BUTTON
    if isHovered(x, y,play_button) and screen_manager == "main_menu" then
    	transition_inProgress = true
    	screen_manager = "room_one"
        app_manager = "game"
    end
    
    --RETRY BUTTON
    if isHovered(x,y, retry_button) and screen_manager == "bad_ending" then
       conversation_no = 0
            screen_manager = "main_menu"
            room_one.bad_ending = false
            room_four.talked = false
            room_three.task = false
            room_three.moveable_box = {x = 410,y = 130,w = 20,h = 20 }
            materials = {
    one = "",
    two = "",
    three = "",
    four = "",
    five = "",
}
        days_left = 8
        item_list = {
    red_gem_salt = 0,
    apples = 0,
    blueberries = 0 ,
    fire_leak = 0,
    apples_condition = " ",
    complete = false 
}
        moon = {x = 600, y = 200, up = true, down = false}
        player = {x = 200, y = 120,w = 32, h = 32, sx = 1, offset = 0, walking = false, left = false, right = false}
    end
    --ROOM THREE
   if screen_manager == "room_three" then
      if isHovered(x, y, conversation_option_buttons.one) then
          text_transition_inProgress = true
          conversation_no = conversation_no + 1
          
      end 
      
      if isHovered(x, y, conversation_option_buttons.two) and conversation_no <= 1 then
          conversation_no = 4
          
      end
      
      if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 2 then
          transition_inProgress = true
          screen_manager = "game_two"
          app_manager = "mini_game"
          game_two.enemy_health = 2
          game_two.player_health = 4
          
      end 
   end
   
   --MINI GAME TWO 
   if isHovered(x, y, game_two.attack_button) and colliderect(game_two.green_line, game_two.red_line) then
       game_two.enemy_health = game_two.enemy_health - 1
       
   end
   
   if isHovered(x, y, game_two.attack_button) and not colliderect(game_two.green_line, game_two.red_line) then
       game_two.player_health = game_two.player_health - 1
       
   end   
   
   
   if screen_manager == "room_four" then
       if isHovered(x, y, conversation_option_buttons.one) then
          text_transition_inProgress = true
          conversation_no = conversation_no + 1
       end
       if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 6 then
          transition_inProgress = true
          screen_manager = "bad_ending"
          app_manager = "menu"
          scenario = 3
       end
   end
   
   if screen_manager == "room_five" then
       if isHovered(x, y, conversation_option_buttons.one) then
          text_transition_inProgress = true
          conversation_no = conversation_no + 1
       end
       
       
       if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 0 then
          text_transition_inProgress = true
          conversation_no = 4
       end
       
       if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 2 then
          text_transition_inProgress = true
          conversation_no = 5
       end
       
   end
   
   if screen_manager == "room_six" then
       if isHovered(x, y, conversation_option_buttons.one) then
          text_transition_inProgress = true
          conversation_no = conversation_no + 1
       end
       
       
       if isHovered(x, y, conversation_option_buttons.two) and conversation_no == 0 then
          text_transition_inProgress = true
          conversation_no = 7
       end
       
   end
   
   if screen_manager == "true_ending" then
       if isHovered(x, y, true_ending.one) then
          text_transition_inProgress = true
          conversation_no = conversation_no + 1
       end
   end
end
    
function love.mousereleased()
    
    mouse_pressed = false
end
