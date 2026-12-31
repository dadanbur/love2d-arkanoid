brick_sprites = {}
paddle_sprites = {}
ball_sprites={}
powerup_sprites={}
laser_sprites = {}

-- Background images
fields = {}

-- Load all graphics resources
function load_graphics()
    -- Brick spritesheet
    brick_images = love.graphics.newImage("assets/sprites/spritesheet-bricks.png")
    -- Set image filtering
    brick_images:setFilter("nearest", "nearest") 

    -- Paddle
    paddle_01 = love.graphics.newImage("assets/sprites/paddle1.png")
    paddle_01:setFilter("nearest", "nearest") 

    paddle_images = love.graphics.newImage("assets/sprites/spritesheet-paddle.png")
    paddle_images:setFilter("nearest", "nearest") 

    -- Playfield
    field = love.graphics.newImage("assets/backgrounds/field.png")
    field:setFilter("nearest", "nearest") 
    --field_01 = love.graphics.newImage("assets/backgrounds/field1.png")
    --field_01:setFilter("nearest", "nearest") 

    for i = 1, 4 do
        fields[i] = love.graphics.newImage(
            "assets/backgrounds/field" .. i .. ".png"
        )

        fields[i]:setFilter("nearest", "nearest")
    end

    -- Powerup 
    powerup_images = love.graphics.newImage("assets/sprites/spritesheet-powerups.png")
    powerup_images:setFilter("nearest", "nearest") 

    -- Load sprites
    ball_sprites = load_sprites(paddle_images, ball_sprite_data)
    brick_sprites = load_sprites(brick_images, brick_sprite_data)
    paddle_sprites = load_sprites(paddle_images, paddle_sprite_data)
    --paddle.animation.sprites = load_sprites(paddle_images, paddle_sprite_data)
    --load_sprites(brick_images, brick_sprite_data)
    paddle.animation.sprites = paddle_sprites.normal
    powerup_sprites = load_sprites(powerup_images, powerup_sprite_data)

    laser_sprites = load_sprites(paddle_images, laser_sprite_data)

   -- Arkanoid logo
    arkanoid_logo_01 = love.graphics.newImage("assets/arkanoid-logo-1.png")
    arkanoid_logo_03 = love.graphics.newImage("assets/arkanoid-logo-3.png")
    arkanoid_logo_03:setFilter("linear", "linear")

    arcade_font = love.graphics.newFont("assets/fonts/ARCADE_N.TTF", 8)
    love.graphics.setFont(arcade_font)
    arcade_font:setFilter("nearest", "nearest")
end


-- Load sprites from a spritesheet
function load_sprites_old(image, sprite_data)

    local sprites = {}

    local image_width, image_height = image:getDimensions()

    for name, data in pairs(sprite_data) do

        sprites[name] = love.graphics.newQuad(
            data.x,
            data.y,
            data.width,
            data.height,
            image_width,
            image_height
        )

    end

    return sprites

end


-- Load sprites from a spritesheet
function load_sprites(image, sprite_data)

    local sprites = {}

    local image_width, image_height = image:getDimensions()

    for name, data in pairs(sprite_data) do

        sprites[name] = {}

        -- Animated sprites
        if data.animation then

            for i, frame in ipairs(data.animation) do

                sprites[name][i] = love.graphics.newQuad(
                    frame.x,
                    frame.y,
                    frame.width,
                    frame.height,
                    image_width,
                    image_height
                )

            end

        -- Static sprites
        else

            sprites[name] = love.graphics.newQuad(
                data.x,
                data.y,
                data.width,
                data.height,
                image_width,
                image_height
            )

        end

    end

    return sprites

end


function draw_balls()
    for _, ball in ipairs(balls) do
        draw_ball(ball)
    end
end

function draw_ball(ball)
    -- Draw ball shadow
    love.graphics.setColor(0, 0, 0, 1)
    love.graphics.draw(
        paddle_images,
        ball_sprites["normal"],
        ball.x + 2,
        ball.y + 2
    )

    -- Draw ball sprite
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(
        paddle_images,
        ball_sprites["normal"],
        ball.x,
        ball.y
    )

end


function draw_bricks_old()

    for _, brick in ipairs(bricks) do

        if brick.alive then

            -- Brick body
            love.graphics.setColor(palette[brick.col])
            love.graphics.rectangle(
                "fill",
                brick.x,
                brick.y,
                brick.width,
                brick.height
            )

            if brick.flash > 0 then
                draw_brick_flash(brick)
            end

            -- Bottom outline
            love.graphics.setColor(0, 0, 0)
            love.graphics.line(
                brick.x,
                brick.y + brick.height,
                brick.x + brick.width,
                brick.y + brick.height
            )

            -- Right outline
            love.graphics.line(
                brick.x + brick.width,
                brick.y,
                brick.x + brick.width,
                brick.y + brick.height
            )

            -- Silver highlights
            if brick.type == 9 then
                --draw_silver_brick(brick)
            end

            -- Golden highlights
            if brick.type == 10 then
                --draw_gold_brick(brick)
            end

        end
    end

    love.graphics.setColor(1, 1, 1)

end


function draw_bricks()

    for _, brick in ipairs(bricks) do

        if brick.alive then

           -- Draw brick sprite
            love.graphics.draw(
                brick_images,
                brick_sprites[brick.sprite],
                brick.x,
                brick.y
            )

            if brick.flash then
                draw_brick_flash(brick)
            end
        end
    end

    love.graphics.setColor(1, 1, 1)

end

function draw_bricks_shadow()
    local shadow_dx = 5
    local shadow_dy = 6

    -- Shadow color and opacity
    love.graphics.setColor(0, 0, 0, 0.5)

    for _, brick in ipairs(bricks) do
        if brick.alive then
            love.graphics.draw(
                brick_images,
                brick_sprites[brick.sprite],
                brick.x + shadow_dx,
                brick.y + shadow_dy
            )
        end
    end

    -- Restore default color
    love.graphics.setColor(1, 1, 1, 1)
end

function draw_brick_flash(brick)
    if not brick.flash then return end

    brick.flash_timer = brick.flash_timer + 1

    local frame_duration = 0.8

    if brick.flash_timer >= frame_duration then
        brick.flash_timer = brick.flash_timer - frame_duration
        brick.flash_frame = brick.flash_frame + 1

        if brick.flash_frame > 6 then
            brick.flash = false
            brick.flash_frame = 1
        end
    end

    local sprite = brick.sprite .. "_" .. brick.flash_frame

    --love.graphics.print(sprite, 300,10)

    love.graphics.draw(
        brick_images,
        brick_sprites[sprite],
        brick.x,
        brick.y
    )
end


function draw_game_playfield()
	local left_x  = PLAYFIELD_X
	local top_y   = PLAYFIELD_Y

    local background = levels[round].background

    love.graphics.draw(fields[background], left_x, top_y)
end

function draw_game_playfield_frame()
	local left_x  = PLAYFIELD_X
	local top_y   = PLAYFIELD_Y

    love.graphics.draw(field, left_x, top_y)
end


function draw_debug_areas()

    -- Screen
    love.graphics.setColor(158/255, 158/255, 158/255)
    love.graphics.rectangle("fill", 0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)

    -- Top HUD
    love.graphics.setColor(255/255, 144/255, 0/255)
    love.graphics.rectangle("fill",
        TOP_HUD_X, TOP_HUD_Y,
        SCREEN_WIDTH - LEFT_MARGIN, TOP_HUD_HEIGHT
    )

    -- Playfield
    love.graphics.setColor(0/255, 112/255, 255/255)
    love.graphics.rectangle("fill",
        PLAYFIELD_X, PLAYFIELD_Y,
        PLAYFIELD_WIDTH, PLAYFIELD_HEIGHT
    )

    -- Game
    love.graphics.setColor(0, 1, 0)
    love.graphics.rectangle("fill",
        GAME_X, GAME_Y,
        GAME_WIDTH, GAME_HEIGHT
    )

    love.graphics.setColor(1, 1, 1)
end

function draw_pills()
    --love.graphics.print("PILLS: " .. #pills, 0, 0)
    for _, pill in ipairs(pills) do
        draw_pill(pill)
    end
end

function draw_pill(pill)
	--if pill.type == POWERUP_NONE then return end

    -- Get sprite animation
    local sprite = powerup_sprites[pill.sprite]

    -- Draw pill shadow
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.draw(
        powerup_images,
        sprite[pill.frame],
        pill.x + 2,
        pill.y + 2
    )

    -- Draw pill
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(
        powerup_images,
        sprite[pill.frame],
        pill.x,
        pill.y
    )

end


function draw_active_powerups()

    local x = HUD_X + 20
    local y = HUD_Y + 180

    for powerup, time in pairs(active_powerups) do

        local p = powerup_types[powerup]
        local sprite = powerup_sprites[p.sprite]

        -- Blink during the last 5 seconds
        local blink = time <= 5 and math.floor(time * 10) % 2 == 0

        if not blink then

            -- Draw sprite
            love.graphics.draw(
                powerup_images,
                sprite[1],
                x,
                y
            )

            -- Draw name
            print_text(p.name, x + 20, y - 1, ALIGN_LEFT, COLOR_WHITE)
            --print_text(p.name, x + 20, y - 1, ALIGN_LEFT, p.color)
        end

        y = y + 12

    end

end

function draw_bullets()
    for _, shot in ipairs(laser_shots) do
        for _, bullet in ipairs(shot.bullets) do
            love.graphics.draw(paddle_images, laser_sprites.bullet, bullet.x, bullet.y)
        end
    end
end

function draw_laser_explosions()
    for _, explosion in ipairs(laser_explosions) do
        love.graphics.draw(
            paddle_images,
            laser_sprites.explosion[explosion.frame],
            explosion.x,
            explosion.y
        )
    end
end