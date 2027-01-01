pills={}
active_powerups = {}

function spawn_random_pill(x, y)

    -- Check drop probability
    if not demo_mode and love.math.random() > POWERUP_DROP_CHANCE then
    --if love.math.random() > POWERUP_DROP_CHANCE then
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
        powerup = POWERUP_DEMO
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
        paddle.laser = true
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

	if kind == POWERUP_BREAK then
	    next_level()
	    active_powerups[kind] = 60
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
        paddle.laser = false
	    return
	end    

end

function deactivate_all_powerups()
    for _, powerup in ipairs(active_powerups) do
        deactivate_powerup(powerup)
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

laser_shots = {}
laser_explosions = {}

function fire_lasers()
    if not paddle.laser then return end

    -- Solo si cabe un par completo (m�ximo 4 balas = 2 pares)
    if #laser_shots > 2 then return end

    local y = paddle.y - 4
    local left_x  = paddle.x + 10
    local right_x = paddle.x + paddle.width - 13

    local shot = {
        bullets = {
            { x = left_x,  y = y, width = 3, height = 8, speed = PADDLE_LASER_SPEED },
            { x = right_x, y = y, width = 3, height = 8, speed = PADDLE_LASER_SPEED }
        }
    }

    table.insert(laser_shots, shot)

    play_sfx("fire_lasers")
end

function update_bullets(dt)
    for i = #laser_shots, 1, -1 do
        local shot = laser_shots[i]

        -- 1) Move every bullet in the pair
        for _, bullet in ipairs(shot.bullets) do
            bullet.y = bullet.y - bullet.speed * dt
        end

        -- 2) Check collisions after moving
        local hit = false
        local out = false

        for _, bullet in ipairs(shot.bullets) do
            if bullet.y + bullet.height < GAME_Y then
                out = true
                break
            elseif check_bullet_bricks(bullet) then
                hit = true
                break
            end
        end

        if hit then
            -- Both bullets explode when either one hits
            for _, bullet in ipairs(shot.bullets) do
                spawn_explosion(bullet.x, bullet.y)
            end
            table.remove(laser_shots, i)

        elseif out then
            -- The pair left the top of the playfield: remove without explosion
            table.remove(laser_shots, i)
        end
    end
end

function spawn_explosion(x, y)
    table.insert(laser_explosions, {
        x = x,
        y = y,
        timer = 0,
        frame = 1
    })
end

function update_laser_explosions(dt)
    for i = #laser_explosions, 1, -1 do
        local explosion = laser_explosions[i]

        explosion.timer = explosion.timer + dt
        explosion.frame = math.floor(
            explosion.timer / PADDLE_LASER_EXPLOSION_FRAME_TIME
        ) + 1

        if explosion.frame > #laser_sprites.explosion then
            table.remove(laser_explosions, i)
        end
    end
end