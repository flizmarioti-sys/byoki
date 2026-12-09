Menu = {}

ending_msg1 = ""
ending_msg2 = ""
ending_msg3 = ""
ending_msg4 = ""
ending_msg5 = ""
retry_button = {x = 250,y = 230, w = 200, h = 100}
function Menu.menu_update()
    if screen_manager == "main_menu" then
    	main_menu_update()
        
    elseif screen_manager == "bad_ending" then
        bad_ending_update()
        
    elseif screen_manager == "true_ending" then
    	true_ending_update()
        
    end
end

function Menu.menu_draw()
    if screen_manager == "main_menu" then
    	main_menu_draw()
        
    elseif screen_manager == "bad_ending" then
    	bad_ending_draw()
        
    elseif screen_manager == "true_ending" then
    	true_ending_draw()
        
    end
    
    
    
end


function main_menu_update()
    changing_state = "menu"
    
    local play_button = {x = 250, y = 95, w = 100, h = 50}
    
    if colliderect(mouse, play_button) then
    	transition_inProgress = true
    end
    
    if transition_screen >= 0.5 then
        transition_inProgress = false
    	screen_manager = "room_one"
        app_manager = "game"
    end
end

function main_menu_draw()
    
    love.graphics.setColor(1,1,1)
    love.graphics.print("BYŌKI",250,0,0,4,4)
    
    
    love.graphics.print("PLAY", 280, 100, 0,3,3)
    --love.graphics.rectangle("line", 275, 95,100,50)
    
end

function bad_ending_update()
    
    if scenario == 1 then
    	ending_msg1 = "Byoki's mother went instead. she fell off a cliff and met her end. soon after, byoki passed away ."
        ending_msg2 = "Now that you were all alone and depressed you committed suicide ."
    end
    
    if scenario == 2 then
    	ending_msg1 = "you were murdered by a serial killer. Byoki died of disease and when your mother finished grieving"
        ending_msg2 = "she went to search for you and was killed by the same serial killer."
    end
    
    if scenario == 3 then
    	ending_msg1 = "You where given divine punishment for insulting the creation of a god/developer. god sent another person"
        ending_msg2 = "to save Byoki .Word about you death spread countrywide and believers of God grew.Now you where"
        ending_msg3 = "a bad example in the scripture and many despised you including Byoki."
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
    
    love.graphics.print("TRY AGAIN", 250, 220, 0, 3, 3)
end

function true_ending_update()
    
end

true_ending = {
    msg1 = "",
    msg2 = "",
    msg3 = "",
    msg4 = ""
}
function true_ending_draw()
    love.graphics.setColor(0,1,0)
    
    if scenario == 10 then
        love.graphics.print("SECRETE ENDING", 150,0,0,4,4)
        true_ending.msg1 = "you killed the serial killer but, were too tired and injured to continue the journey so you searched the"
        true_ending.msg2 = "dead body for any valiables and found an alexir and went back home. Turns out the alexir you found was"
        true_ending.msg3 = "a high grade elixir only 2 in the world so byoki was healed and the three of you lived peaceful lives ."
    
    end
    
    love.graphics.print(true_ending.msg1, 30, 80)
    love.graphics.print(true_ending.msg2, 30, 100)
    love.graphics.print(true_ending.msg3, 30, 120)
    love.graphics.print(true_ending.msg4, 30, 140)
end

return Menu
