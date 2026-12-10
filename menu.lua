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
    	ending_msg1 = "You where given divine punishment for insulting the creation of the developer. Byoki received"
        ending_msg2 = "a visit from the strange messanger and he told him everything about you and your response to the"
        ending_msg3 = "the question. He felt so betraid he and cried till the very hour he died"
    end
    
    if scenario == 4 then
        ending_msg1 = "you run back home to give the medicine to your brother Byoki. When you arrived your mother"
        ending_msg2 = "runs towards you and hugs you. She then takes the medicine and feeds it Byoki. Turns out its poisonous"
        ending_msg3 = ". Everyone is confused but, the you remember what the merchant told you about the apples"
        ending_msg4 = "now you live with guilt knowing you're the reason your brother died and you die with that secrete"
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

true_ending = {
    msg1 = "",
    msg2 = "",
    msg3 = "",
    msg4 = "",
    one = {x = 300, y = 200, w = 200, h = 100}
}
function true_ending_update()
    
    
    if scenario == 4 then
      if conversation_no == 0 then
            true_ending.msg1 = "you put the alexir in your bag and hurried back home. You felt a mix of joy and fear. many question went"
            true_ending.msg2 = "through you mind : will Byoki truely be healed ? are you too late ? who was that so called messanger of the"
            true_ending.msg3 = "creator. after what felt like forever, you finally arrived home. When your mother saw you coming, she came"
            true_ending.msg4 = "out to welcome you. She had a mixed expression. It was one of great joy but had a hint of great sadness"
        end
        if conversation_no == 1 then
        	true_ending.msg1 = "......................         afew days later       ...................."
            true_ending.msg2 = " "
            true_ending.msg3 = " "
            true_ending.msg4 = " "
        end
        
        if conversation_no == 2 then
        	true_ending.msg1 = "you brothers condition had almost completely vanished it was almost hard to believe he almost died ."
            true_ending.msg2 = "One night, Byoki asked you if you could talk privately. so, you went by the adge of a lake ."
            true_ending.msg3 = " "
            true_ending.msg4 = " " 
        end
        
        if conversation_no == 3 then
        	true_ending.msg1 = "Byoki : thankyou again for finding the cure for me"
            true_ending.msg2 = "You : I've told you time and again it was the natural thing to do"
            true_ending.msg3 = "Byoki : while you were gone a messanger of the creator passed by and he told me that i'm just in a"
            true_ending.msg4 = "simulation and that you come from a different world much bigger than this one."
            
        end
        if conversation_no == 4 then
        	true_ending.msg1 = "I felt betraid at first then i realised that you took your time to find a cure for me"
                true_ending.msg2 = "even though it isn't going to affect you. So now i feel really honoured and loved"
                true_ending.msg3 = "You : ....."
                true_ending.msg4 = "Byoki : I guess i should also tell you my secrete"
        end
        if conversation_no == 5 then
        	true_ending.msg1 = "Byoki : the alexir you gave me was never meant to cure my disease it was merely to ease the pain"
            true_ending.msg2 = "before i die. I want you to remember this when you go to your world. I will always lo........"
            true_ending.msg3 = " "
            true_ending.msg4 = " "
            
        end
        if conversation_no == 6 then
           true_ending.msg1 = "In that moment Byoki's eyes closed and he fell straight in the lake. You tried to find him but to no avail"
           true_ending.msg2 = "when you came back your mother hugged you and was reduced to tears because she knew" 
           true_ending.msg3 = "that his time had come"
           true_ending.msg4 = " "
        end
        
        if conversation_no == 7 then
           true_ending.msg1 = "                     a message from the creator"
           true_ending.msg2 = "thankyou very much for playing Byoki if you didn't like this ending there is a secrete"
           true_ending.msg3 = "ending but i won't tell you how to get there. BYEEE :D"
           true_ending.msg4 = " " 
        end
        
        
    
    end
end


function true_ending_draw()
    love.graphics.setColor(0,1,0)
    if scenario == 4 then
    	love.graphics.print("TRUE ENDING", 150,0,0,4,4)
    end
    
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
    
    love.graphics.print("NEXT", 300, 200, 0, 3,3)
end

return Menu
