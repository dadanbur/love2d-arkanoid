-- Configuration
require("config")

-- Game data
require("data.sprite_data")
require("data.brick_data")
require("data.levels")
require("data.powerup_data")

-- Game modules
require("src.colors")
require("src.graphics")
require("src.print")
require("src.audio")
require("src.paddle")
require("src.ball")
require("src.brick")
require("src.powerup")
require("src.state_manager")


function love.load()
    love.window.setTitle("Arkanoid")

    demo_mode = false
    lives = 3
    score = 0
    round = 1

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
   
    --change_state(intro_state)

    -- Initialize game
    start_game()

    --create_level(round)
end

function love.update(dt)
 
    update_state(dt)

    --gameplay_update(dt)
    
end


function love.draw()
    draw_state()

    -- love.graphics.clear(0, 0, 0)

    -- -- Aplicar escala de dibujo
    -- love.graphics.push()
    -- love.graphics.scale(WINDOW_SCALE, WINDOW_SCALE)

    -- love.graphics.setColor(1, 1, 1, 1)

    -- gameplay_draw()

    -- love.graphics.pop()
end

function love.keypressed(key)
    keypressed_state(key)

    -- if demo_mode and key == "x" then
    --     round = round + 1
    --     create_level(round)
    -- end

    -- if key == "z" and paddle.laser then
    --     fire_lasers()
    -- end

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


function start_game()
    lives = 3
    score = 0
    round = 1

    if demo_mode then
    	lives = 300
    	round = 1
    end

    balls = {}
    laser_shots = {}
    pills = {}
    active_powerups = {}

    paddle.x = PADDLE_X
    paddle.width = PADDLE_WIDTH
    paddle.laser = false
    paddle.animation.sprites = paddle_sprites.normal
    --paddle.animation.sprites = paddle_sprites.animation,

    paddle.dx = 0

    local ball = create_ball()
    table.insert(balls, ball)
    reset_ball(ball)

    change_state(intro_state)
end

function init_level()
	deactivate_all_powerups()
	active_powerups = {}
	pills = {}
	bricks = {}
	create_level(round)	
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

function next_level()
    round = round + 1

    if round > #levels then
        -- Game completed
        change_state(gamecompleted_state)
        return
    end

    paddle.x = PADDLE_X
    create_level(round)
    balls = {}
    local ball = create_ball()
    table.insert(balls, ball)
    reset_ball(ball)


    if state_manager.current ~= gamecompleted_state then
		change_state(round_state)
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

    -- Top Hud
    print_text("1UP", 50, 0, ALIGN_CENTER, COLOR_RED)
    local score_text = string.format("%02d", score)
    print_text(score_text, 72, 8, ALIGN_RIGHT, COLOR_WHITE)
    print_text("HIGH SCORE", 130, 0, ALIGN_CENTER, COLOR_RED)
    print_text("50000", 130, 8, ALIGN_CENTER, COLOR_WHITE)
end


function check_collision(a, b)
	if a.x > b.x + b.width  then return false end
	if a.x + a.width < b.x  then return false end
	if a.y > b.y + b.height then return false end
	if a.y + a.height < b.y then return false end
	
	return true
end