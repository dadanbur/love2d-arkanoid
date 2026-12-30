pills={}
active_powerups = {}

function spawn_random_pill(x, y)

    -- Check drop probability
    --if not demo_mode and love.math.random() > POWERUP_DROP_CHANCE then
    if love.math.random() > POWERUP_DROP_CHANCE then
        return
    end

    -- Select random power-up
    local index = love.math.random(1, #powerup_ids)
    local powerup = powerup_ids[index]

    -- Reduce the probability of specific power-ups
    if (powerup == POWERUP_BREAK or powerup == POWERUP_PLAYER) and love.math.random() < 0.5 then
        index = love.math.random(1, #powerup_ids)
        powerup = powerup_ids[index]
    end

    -- Override power-up in demo mode
    if demo_mode and POWERUP_DEMO ~= POWERUP_NONE then
        --powerup = POWERUP_DEMO
    end

    -- Spawn power-up
    spawn_pill(x, y, powerup)

end

function has_powerup(powerup)
    return active_powerups[powerup] ~= nil
end

function spawn_pill(x, y, powerup_type)

    local data = powerup_types[powerup_type]
    if not data then
        return
    end

    local pill = {
        x = x,
        y = y,
        width = 4,
        height = 4,
        type = powerup_type,

        frame = 1,
        timer = 0,

        sprite = data.sprite,
        name = data.name,
        text = data.text,
        label = data.label,
        col = data.color
    }

    table.insert(pills, pill)

end

function update_pills(dt)
    -- Update pills
    for i = #pills, 1, -1 do
        if update_pill(pills[i], dt) then
            table.remove(pills, i)
        end
    end
end

function update_pill(pill)
   pill.timer = pill.timer + 1
   if pill.timer > 10 then
   		pill.timer = 0
   		pill.frame = pill.frame + 1
   		if pill.frame > 8 then pill.frame=1 end
   end
	pill.y = pill.y + 0.75
	if pill.y > GAME_BOTTOM  then 
		return true
	end
	--check collision pill and pad
	if check_collision(pill,paddle) then
		--del(pills,pill)
		--sfx(5)
		activate_powerup(pill.type,10)
		return true 
	end

    return false
end

function activate_powerup(kind, duration)
	active_powerups[kind] = duration

	if kind == POWERUP_SLOW then
	    powerup_slow_ball(true)
	    return
	end     

	if kind == POWERUP_CATCH then
	    return
	end 	      

	if kind == POWERUP_ENLARGE then
        paddle.animation.sprites = paddle_sprites.large
	    paddle.width = PADDLE_WIDTH_LARGE
	    return
	end  

	if kind == POWERUP_LASER then
        paddle.animation.sprites = paddle_sprites.laser
	    return
	end  

	if kind == POWERUP_DISRUPTION then
	    powerup_disruption(balls[1])
	    active_powerups[kind] = 6
	    return
	end  

	if kind == POWERUP_PLAYER then
	    lives = lives + 1
	    active_powerups[kind] = 6
	    return
	end    

end

function deactivate_powerup(kind)
	active_powerups[kind] = nil
 
	if kind == POWERUP_SLOW then
		powerup_slow_ball(false)
		return
	end 

	if kind == POWERUP_CATCH then
	    return
	end 	      	  

	if kind == POWERUP_ENLARGE then
        paddle.animation.sprites = paddle_sprites.normal
	    paddle.width = PADDLE_WIDTH
	    return
	end      

	if kind == POWERUP_LASER then
        paddle.animation.sprites = paddle_sprites.normal
	    return
	end    

end

function powerup_slow_ball(active)

    for _, ball in ipairs(balls) do

        if active then
            ball.speed = BALL_SPEED_SLOW
        else
            ball.speed = BALL_SPEED
        end

    end

end

function powerup_disruption(ball)
	local b2 = duplicate_ball(ball)
	local b3 = duplicate_ball(ball)

	set_angle(ball,0)
	set_angle(b2,1)
	set_angle(b3,2)

	table.insert(balls, b2)
    table.insert(balls, b3)
end

function update_powerups(dt)

    for powerup, time in pairs(active_powerups) do

        time = time - dt

        if time <= 0 then
            deactivate_powerup(powerup)
        else
            active_powerups[powerup] = time
        end

    end

end