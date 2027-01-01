-- Balls
balls={}

function create_ball()
	local ball = {
		x = paddle.x + paddle.width / 2,
        y = paddle.y - 2,
		old_x = 0,
		old_y = 0,
		r = 2,
		dx = BALL_DIAG,
		dy = -BALL_DIAG,
		--sprite = BALL_SPRITE,
		speed = BALL_SPEED,
		stuck = true,
		mega = false,
		gold_hits = 0,
		stuck_timer = 0
	}
	
	return ball
end

function duplicate_ball(ball)
	local b = create_ball()
	b.x = ball.x
	b.y = ball.y
	b.dx = ball.dx
	b.dy = ball.dy 
	b.ang = ball.ang
	b.speed = ball.speed
	b.mega = ball.mega
	b.sprite = ball.sprite
	b.stuck = false

	return b 
end

function sign(n)
	 if n < 0 then return -1
	 elseif n > 0 then return 1
	 else return 0
	 end
end

function set_angle(ball,ang)
	ball.ang=ang
	if ang == 2 then
		ball.dx = 0.50 * sign(ball.dx)
		ball.dy = 1.30 * sign(ball.dy)
	elseif ang == 0 then
		ball.dx = 1.30 * sign(ball.dx)
		ball.dy = 0.50 * sign(ball.dy)
	else
		ball.dx=sign(ball.dx)
		ball.dy=sign(ball.dy)
	end
end

function update_balls(dt)
    for i = #balls, 1, -1 do
        update_ball(balls[i], dt)
    end
end

function update_ball(ball, dt)

	if ball.stuck then
		update_stuck_ball(ball)
		return
	end

	-- Prevent the ball from getting stuck in an infinite loop
	ball.stuck_timer = ball.stuck_timer + dt
	if ball.stuck_timer >= BALL_STUCK_TIMEOUT then
		nudge_ball(ball)
		ball.stuck_timer = 0
	end

    -- Guardar posición anterior
    ball.old_x = ball.x
    ball.old_y = ball.y

    -- Movimiento
    ball.x = ball.x + ball.dx * ball.speed * dt
    ball.y = ball.y + ball.dy * ball.speed * dt

    -- Rebote contra pared izquierda
    if ball.x - ball.r <= GAME_X then
        ball.x = GAME_X + ball.r
        ball.dx = math.abs(ball.dx)
        --sfx_06:stop()
        --sfx_06:play()
    end

    -- Rebote contra pared derecha
    if ball.x + ball.r >= GAME_X + GAME_WIDTH then
        ball.x = GAME_X + GAME_WIDTH - ball.r 
        ball.dx = -math.abs(ball.dx)
        --sfx_06:stop()
        --sfx_06:play()
    end

    -- Rebote contra pared superior
    if ball.y - ball.r <= GAME_Y then
        ball.y = GAME_Y + ball.r
        ball.dy = math.abs(ball.dy)
        --sfx_06:stop()
        --sfx_06:play()
    end

    -- Rebote contra pared inferior
    if ball.y + ball.r >= GAME_BOTTOM then
		if demo_mode then
			ball.y = GAME_BOTTOM - ball.r
			ball.dy = -math.abs(ball.dy)
		else
			remove_ball(ball)
			return
		end
    end

    check_ball_paddle(ball)
    check_ball_bricks(ball)
end

function remove_ball(ball)
	--sfx(2)
	
 	local index
    for i, b in ipairs(balls) do
        if b == ball then
            index = i
            break
        end
    end

	if #balls <= 1 then
	
		lives = lives - 1
		
		if lives > 0 then
			balls[1] = create_ball()
			reset_ball(balls[1])
		else
			table.remove(balls, index)
			change_state(gameover_state)
		end
		
	else 
		table.remove(balls, index)
	end
end

function reset_ball(ball)
	ball.stuck = true
	paddle.stuck_catch = math.floor(paddle.width / 2) + 4

	ball.x = paddle.x + paddle.stuck_catch
	ball.y = paddle.y - ball.r

	ball.gold_hits = 0

end

function nudge_ball(ball)

    local BALL_NUDGE_STRENGTH = 0.35

    -- Store original speed
    local speed = math.sqrt(ball.dx * ball.dx + ball.dy * ball.dy)

    -- Apply a small random direction adjustment
	ball.dx = ball.dx + (love.math.random() - 0.5) * BALL_NUDGE_STRENGTH
	ball.dy = ball.dy + (love.math.random() - 0.5) * BALL_NUDGE_STRENGTH

    -- Restore original speed
    local magnitude = math.sqrt(ball.dx * ball.dx + ball.dy * ball.dy)

    if magnitude > 0 then
        ball.dx = (ball.dx / magnitude) * speed
        ball.dy = (ball.dy / magnitude) * speed
    end

    -- Debug information
    --if demo_mode then
    --    printh(
    --        "NUDGE BALL " ..
    --        " dx=" .. ball.dx ..
    --        " dy=" .. ball.dy ..
    --        " speed=" .. speed
    --    )
    --end
end

function update_stuck_ball(ball)
	-- Keep the ball attached to the paddle
	ball.x = paddle.x + math.floor(paddle.width / 2)
	ball.y = paddle.y - ball.r - 2
	
	-- Launch on X
	if ball.stuck and love.keyboard.isDown("z") then
		-- Calculate launch direction from current ball position
		--ball.dx, ball.dy = get_paddle_direction(ball.x)
	   ball.dy = -math.abs(ball.dy)
	   ball.stuck = false
	   --pad.stuck_catch = 0
	end
	
end

function check_ball_paddle(ball)
    local pad = paddle

	-- Ignore collision if the ball is moving upwards
	if ball.dy <= 0 then
	    return
	end

	
	-- Check collision with the paddle
	if ball.x + ball.r >= pad.x
	and ball.x - ball.r <= pad.x + pad.width
	and ball.y + ball.r >= pad.y
	and ball.y - ball.r <= pad.y + pad.height then
	
		ball.stuck_timer = 0
	
		-- Place the ball above the paddle
		ball.y = pad.y - ball.r - 3
		
		if has_powerup(POWERUP_CATCH) then
			ball.stuck = true
			pad.stuck_catch = ball.x - pad.x
			return
		end	
		
		-- Calculate bounce direction
		ball.dx, ball.dy = get_paddle_direction(ball.x)

        play_sfx("hit_paddle")
	end

end

function check_ball_bricks(ball)
	for _, brick in ipairs(bricks) do	
		if brick.alive
			and ball.x + ball.r >= brick.x
			and ball.x - ball.r <= brick.x + brick.width
			and ball.y + ball.r >= brick.y
			and ball.y - ball.r <= brick.y + brick.height then
				
            play_sfx("hit_brick")
			hit_brick(brick,ball)
			return
		end
	end
end

function hit_brick(brick, ball)

	-- Determine collision direction from previous position
	local from_left = ball.old_x + ball.r <= brick.x
	local from_right = ball.old_x - ball.r >= brick.x + brick.width
	local from_top = ball.old_y + ball.r <= brick.y
	local from_bottom = ball.old_y - ball.r >= brick.y + brick.height
    
    -- Resolve collision
    if from_left then
        ball.x = brick.x - ball.r
        ball.dx = -math.abs(ball.dx)

    elseif from_right then
        ball.x = brick.x + brick.width + ball.r
        ball.dx = math.abs(ball.dx)

    elseif from_top then
        ball.y = brick.y - ball.r
        ball.dy = -math.abs(ball.dy)

    elseif from_bottom then
        ball.y = brick.y + brick.height + ball.r
        ball.dy = math.abs(ball.dy)
    else
		-- Ball is already inside the brick.
		-- Push it out using the smallest penetration.

		local left = ball.x + ball.r - brick.x
		local right = brick.x + brick.width - (ball.x - ball.r)
		local top = ball.y + ball.r - brick.y
		local bottom = brick.y + brick.height - (ball.y - ball.r)

		local penetration_x = math.min(left, right)
		local penetration_y = math.min(top, bottom)

		if penetration_x < penetration_y then

			if ball.x < brick.x + brick.width / 2 then
				ball.x = brick.x - ball.r
				ball.dx = -math.abs(ball.dx)
			else
				ball.x = brick.x + brick.width + ball.r
				ball.dx = math.abs(ball.dx)
			end

		else

			if ball.y < brick.y + brick.height / 2 then
				ball.y = brick.y - ball.r
				ball.dy = -math.abs(ball.dy)
			else
				ball.y = brick.y + brick.height + ball.r
				ball.dy = math.abs(ball.dy)
			end

		end
	end    

	-- Damage the brick after resolving the collision
	if not ball.mega or brick.hits < 0 then
		damage_brick(brick)
	end

	-- Flash silver/gold bricks
	if brick.type == 9 or brick.type == 10 then
		brick.flash = true
	end

end

function damage_brick(brick)
	if brick.hits > 0 then
		brick.hits = brick.hits - 1
		
		if brick.hits == 0 then
			brick.alive = false
			score = score + brick.score
			remaining_bricks = remaining_bricks - 1
			if remaining_bricks == 0 then
        	    next_level()
				--round = round + 1
				--create_level(round)
        	end
        	spawn_random_pill(brick.x,brick.y)
		end
	end
end