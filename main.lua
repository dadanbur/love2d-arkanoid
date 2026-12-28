-- Configuration
require("config")

-- Game data
require("data.sprite_data")
require("data.brick_data")
require("data.levels")
require("data.powerup_data")

-- Game modules
require("src.graphics")
require("src.audio")
require("src.paddle")
require("src.ball")
require("src.brick")
require("src.powerup")

palette = {
    [0]  = {0.000, 0.000, 0.000}, -- Black
    [1]  = {1.000, 1.000, 1.000}, -- White
    [2]  = {1.000, 0.000, 0.000}, -- Red
    [3]  = {1.000, 0.565, 0.000}, -- Orange
    [4]  = {1.000, 1.000, 0.000}, -- Yellow
    [5]  = {0.000, 1.000, 0.000}, -- Green
    [6]  = {0.000, 0.439, 1.000}, -- Blue
    [7]  = {1.000, 0.000, 1.000}, -- Violet
    [8]  = {0.902, 0.420, 0.604}, -- Pink
    [9]  = {0.910, 0.710, 0.549}, -- Light peach
    [10] = {0.341, 0.231, 0.188}, -- Brown
    [11] = {0.537, 0.345, 0.239}, -- Dark brown
    [12] = {0.620, 0.620, 0.620}, -- Light gray
    [13] = {0.400, 0.400, 0.400}, -- Dark gray
    [14] = {0.910, 0.353, 0.271}, -- Light red
    [15] = {0.937, 0.631, 0.420}  -- Peach
}



function love.load()
    love.window.setTitle("Arkanoid")

    demo_mode = true
    lives = 3
    score = 0
    round = 3

    love.window.setMode(
        SCREEN_WIDTH * WINDOW_SCALE,
        SCREEN_HEIGHT * WINDOW_SCALE,
        {
            resizable = false,
            vsync = 1
        }
    )

    -- Load all graphics resources
    load_graphics()

    -- Load audio sounds
    load_audio()
   
    -- Initialize game
    table.insert(balls, create_ball())   

    create_level(round)	
end

function love.update(dt)
 
    update_paddle(dt)
    
    for _, ball in ipairs(balls) do
        update_ball(ball, dt)
    end

    update_pills(dt)
    update_powerups(dt)

end


function love.draw()
    love.graphics.clear(0, 0, 0)

    -- Aplicar escala de dibujo
    love.graphics.push()
    love.graphics.scale(WINDOW_SCALE, WINDOW_SCALE)

    love.graphics.setColor(1, 1, 1, 1)

    draw_game_playfield()
    --draw_debug_areas()

    draw_hud_score()
 
    -- Dibujar todas las bolas
    draw_balls()

    --love.graphics.rectangle("fill", paddle.x, paddle.y, PADDLE_WIDTH, PADDLE_HEIGHT)
    --love.graphics.draw(paddle_01, paddle.x, paddle.y)
    draw_paddle()



    draw_bricks_shadow()
    draw_bricks()

    draw_pills()
    draw_active_powerups()

    draw_game_playfield_frame()



    love.graphics.pop()
end

function love.keypressed(key)

    if demo_mode and key == "x" then
        round = round + 1
        create_level(round)
    end

end

function draw_paddle()
    local x = paddle.x
    local y = paddle.y

    local sprite = paddle.animation.sprites[paddle.animation.current_frame]

    -- Draw shadow
    love.graphics.setColor(0, 0, 0, 1)
    love.graphics.draw(paddle_images, sprite, x + 3, y + 3)

    -- Draw original ship
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(paddle_images, sprite, x, y)
end

function create_level(level_index)

    bricks = {}
    remaining_bricks = 0

    local level = levels[level_index].pattern
    local bricks_y = GAME_Y + levels[level_index].bricks * 8

    for row = 1, #level do

        local level_line = level[row]

        for col = 1, #level_line do

            local elem = string.sub(level_line, col, col)

            -- Empty brick
            if elem ~= BRICK_EMPTY then

                local data = brick_types[elem]

                if data then
                    create_brick(data, col, row, bricks_y)

                    -- Count only breakable bricks
                    if data.hits > 0 then
                        remaining_bricks = remaining_bricks + 1
                    end
                end

            end
        end
    end
end



function draw_hud_score()
    local x = HUD_X + 10
    local y = 20

    -- Logo
    love.graphics.draw(arkanoid_logo_01, x + 5, y, 0, 0.08)

    x = HUD_X + 20
    y = 100
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.print("LIVES", x, y)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print(lives, x, y + 10)
    love.graphics.setColor(1, 1, 1, 1)

    y = y + 25
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.print("SCORE", x, y)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print(score, x, y + 10)
    love.graphics.setColor(1, 1, 1, 1)

    y = y + 25
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.print("ROUND", x, y)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print(round, x, y + 10)
    love.graphics.setColor(1, 1, 1, 1)
end


function check_collision(a, b)
	if a.x > b.x + b.width  then return false end
	if a.x + a.width < b.x  then return false end
	if a.y > b.y + b.height then return false end
	if a.y + a.height < b.y then return false end
	
	return true
end