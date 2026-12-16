-- Portfolio rewrite of a Drawn2Code / Corona collision exercise.
local physics = require("physics")
physics.start()
physics.setGravity(0, 9.8)
display.setStatusBar(display.HiddenStatusBar)
display.setDefault("background", 0.05, 0.10, 0.18)
local balls, zones = {}, {}
local function label(text,x,y,size)
    return display.newText(text,x,y,native.systemFontBold,size)
end
local function zone(x,name,r,g,b)
    local pad = display.newRect(x,294,240,52)
    pad:setFillColor(r,g,b)
    physics.addBody(pad,"static",{bounce=0.3})
    local counter = label(name.."  0",x,294,16)
    local count = 0
    local function update(n)
        count = n
        counter.text = name.."  "..n
    end
    pad:addEventListener("collision",function(event)
        if event.phase == "began" and balls[event.other] then
            update(count+1)
        end
    end)
    zones[#zones+1] = update
end
zone(120,"RED",0.72,0.17,0.26)
zone(360,"GREEN",0.02,0.42,0.31)
local rotor = display.newRect(240,146,77,77)
rotor:setFillColor(0.24,0.48,0.82)
physics.addBody(rotor,"kinematic",{bounce=0.3})
rotor.angularVelocity = 150
label("Tap above the square to drop a ball",170,19,13)
local reset = label("RESET",433,19,14)
reset:addEventListener("tap",function()
    for ball in pairs(balls) do display.remove(ball) end
    balls = {}
    for _,update in ipairs(zones) do update(0) end
    return true
end)
Runtime:addEventListener("tap",function(event)
    if event.y < 30 or event.y > 105 or event.x < 14 or event.x > 466 then return end
    local ball = display.newCircle(event.x,math.min(event.y,74),12)
    ball:setFillColor(1,0.76,0.22)
    physics.addBody(ball,"dynamic",{radius=12,bounce=0.3,friction=0.3})
    balls[ball] = system.getTimer()
end)
Runtime:addEventListener("enterFrame",function(event)
    for ball,born in pairs(balls) do
        if ball.y > 350 or event.time-born > 8000 then
            balls[ball] = nil
            display.remove(ball)
        end
    end
end)
