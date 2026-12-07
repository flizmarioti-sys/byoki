Menu = {}

function Menu.menu_update()
    if screen_manager == "main_menu" then
    	main_menu_update()
        
    elseif screen_manager == "bad_ending" then
        bad_ending_update()
    end
end

function Menu.menu_draw()
    if screen_manager == "main_menu" then
    	main_menu_draw()
        
    elseif screen_manager == "bad_ending" then
    	bad_ending_draw()
    end
    
end


function main_menu_update()
    
end

function main_menu_draw()
    
end

function bad_ending_update()
    
end

function bad_ending_draw()
    
end
return Menu