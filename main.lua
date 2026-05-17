WINDOW_WIDTH = 1200
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

push = require 'push'

PADDLE_SPEED = 200

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')
    largeFont = love.graphics.newFont('font.ttf',32)
    smallfont = love.graphics.newFont('font.ttf',8)


    love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT, {
        resizable = true,
        vsync = true,
        fullscreen = false
    })

    push.setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, {
        upscale = 'normal'
    })
end

player1Score = 0
player2Score = 0

player1Y = 30
player2Y = VIRTUAL_HEIGHT - 50

function love.update(dt)
    if love.keyboard.isDown('w') then
        player1Y = math.max(0, player1Y - PADDLE_SPEED * dt)
    elseif love.keyboard.isDown('s') then
        player1Y = math.min(VIRTUAL_HEIGHT - 20, player1Y + PADDLE_SPEED * dt)
    end

    if love.keyboard.isDown('up') then
        player2Y = math.max(0, player2Y - PADDLE_SPEED * dt)
    elseif love.keyboard.isDown('down') then
        player2Y = math.min(VIRTUAL_HEIGHT - 20, player2Y + PADDLE_SPEED * dt)
    end

    if love.keyboard.isDown('enter') or
        love.keyboard.isDown('return')
        
end
    
function love.keypressed(key)
    if key == 'escape' then
        love.event.quit()
    end
end

function love.draw()
    push.start()
    love.graphics.clear(37/255,35/255,38/255,1)
    love.graphics.setFont(largeFont)
    --love.graphics.printf('Hello Pong', 0, VIRTUAL_HEIGHT/2 - largeFont:getHeight()/2, VIRTUAL_WIDTH,'center')
    --left paddle
    love.graphics.rectangle('fill',10,player1Y,5,20);

    --right paddle
    love.graphics.rectangle('fill',VIRTUAL_WIDTH - 10,player2Y,5,20)

    --render the ball
    love.graphics.rectangle('fill',(VIRTUAL_WIDTH / 2) - 2,(VIRTUAL_HEIGHT / 2) - 2,4,4)
    push.finish()
end