-- Paddle
paddle = {
    x = PADDLE_X,
    y = PADDLE_Y,
	width = PADDLE_WIDTH,
	height = PADDLE_HEIGHT,
    dx = 0,
    speed = 300,
	friction=1.5
}

paddle.animation = {
    sprites = paddle_sprites.normal,
    current_frame = 1,
    timer = 0,
    frame_duration = 0.25
}

function update_paddle(dt)
   local button_pressed = false

    -- Movimiento hacia la izquierda
    if love.keyboard.isDown("left") then
        button_pressed = true
        paddle.dx = -paddle.speed 
    end

    -- Movimiento hacia la derecha
    if love.keyboard.isDown("right") then
        button_pressed = true
        paddle.dx = paddle.speed 
    end

	if not button_pressed then
		paddle.dx = paddle.dx / paddle.friction
	end	
	
	paddle.x = paddle.x + paddle.dx * dt

    -- Limit paddle movement within the game area
    paddle.x = math.max(GAME_X, math.min(
        paddle.x,
        GAME_X + GAME_WIDTH - paddle.width
    )) 

    update_animation(paddle.animation, dt)
end

function update_animation(animation, dt)
    animation.timer = animation.timer + dt

    if animation.timer >= animation.frame_duration then
        animation.timer = animation.timer - animation.frame_duration

        animation.current_frame = animation.current_frame + 1

        if animation.current_frame > #animation.sprites then
            animation.current_frame = 1
        end
    end
end

function get_paddle_direction(ball_x)
    local pad = paddle

    -- Calculate impact position (0 = left, 1 = right)
    local hit = (ball_x - pad.x) / pad.width

    -- Convert to range [-1, 1]
    hit = hit * 2 - 1

    -- Set direction
    local dx = hit
    local dy = -1

    -- Normalize direction
    local len = math.sqrt(dx * dx + dy * dy)

    return dx / len, dy / len
end