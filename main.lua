--player variables
player = {x = 200, y = 120,w = 32, h = 32, sx = 1, offset = 0, walking = false, left = false, right = false}
player_animation = {}
player_animation_variables = {timer = 0, frame = 1}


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

-- screen transition
transition_screen = 0
transition_inProgress = false

--ending scenarios variables
scenario = 0

--connecting all the code and stuff
local game = require("game")
local menu = require("menu")
local mini_game = require("mini_game")

screen_manager = "room_one"
app_manager = "game"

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

function love.mousepressed(x, y, button)
   
   if button == 1 then
   	mouse_pressed = true
   end 
end

function love.mousereleased()
    
    mouse_pressed = false
end