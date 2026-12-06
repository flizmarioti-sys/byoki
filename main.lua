player = {x = 30, y = 120,w = 32, h = 32, sx = 1, offset = 0, walking = false, left = false, right = false}
player_animation = {}
player_animation_variables = {timer = 0, frame = 1}


game = require('game')
menu = require('menu')

screen_manager = 'room_one'
app_manager = 'game'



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
    
    
end

function love.update()
    if app_manager == "game" then
    	game.game_update()
        
    else
        menu.menu_update()
    end
    
end

function love.draw()
    if app_manager == "game" then
    	game.game_draw()
        
    else
        menu.menu_draw()
    end
    
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end
