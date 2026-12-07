Menu = {}

ending_msg1 = ""
ending_msg2 = ""
ending_msg3 = ""
ending_msg4 = ""
ending_msg5 = ""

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
    
    love.graphics.print("TRY AGAIN", 250, 220, 0, 3, 3)
    
end


function main_menu_update()
    
end

function main_menu_draw()
    
end

function bad_ending_update()
    
    if scenario == 1 then
    	ending_msg1 = "byoki's mother went instead. she fell off a cliff and met her end. soon after , byoki passed away ."
        ending_msg2 = "Now that you were all alone and depressed you committed suicide"
    end
    
end

function bad_ending_draw()
    
    love.graphics.setColor(0.6, 0, 0 )
    love.graphics.print("BAD ENDING", 200, 0,0,4,4)
    
    love.graphics.setColor(0.8,0.8,0.8)
    
    love.graphics.print(ending_msg1, 30, 80)
    love.graphics.print(ending_msg2, 30, 100)
    love.graphics.print(ending_msg3, 30, 120)
    love.graphics.print(ending_msg4, 30, 140)
    love.graphics.print(ending_msg5, 30, 160)
end
return Menu