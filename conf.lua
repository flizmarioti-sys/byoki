function love.conf(t)
    t.window.title = "byoki"
    t.window.resizable = true
    --t.window.highdpi = true
    t.window.fullscreen = false
    t.window.vsync = 1
    
    t.graphics.renderers = {"opengl"}

    t.screenOrientation = "landscape"
end