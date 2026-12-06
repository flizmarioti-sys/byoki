
game = require('game')
menu = require('menu')

screen_manager = 'room_one'
app_manager = 'game'



function love.load()
    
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
