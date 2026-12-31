----------------------------------------------------------------------
-- STATE MACHINE
----------------------------------------------------------------------
-- States:
-- intro_state          -> Title / Start screen
-- round_state          -> Round intro
-- gameplay_state       -> Main gameplay
-- gameover_state       -> Game Over screen
-- gamecompleted_state  -> Game completed screen
----------------------------------------------------------------------

state_manager = {
	current = nil
}

function change_state(new_state)
	if state_manager.current and state_manager.current.leave then
		state_manager.current.leave()
	end
	
	state_manager.current = new_state
	
	if state_manager.current.enter then
		state_manager.current.enter()
	end
end

function update_state(dt)
	if state_manager.current and state_manager.current.update then
        state_manager.current.update(dt)
    end
end

function draw_state()
    -- Save current graphics state
    love.graphics.push()

    -- Apply window scale
    love.graphics.scale(WINDOW_SCALE, WINDOW_SCALE)

    -- Draw current state
    if state_manager.current and state_manager.current.draw then
        state_manager.current.draw()
    end

    -- Restore previous graphics state
    love.graphics.pop()
end

function keypressed_state(key)
    if state_manager.current and state_manager.current.keypressed then
        state_manager.current.keypressed(key)
    end
end

----------------------------------------------------------------------
-- GAMEPLAY STATE
----------------------------------------------------------------------

function gameplay_enter()
end

function gameplay_draw_old()
    draw_background()
    draw_left_margin()
    draw_game_area()
    draw_bricks_shadow()
    draw_bricks()
    draw_balls()
    draw_pad()
    draw_bullets()
    draw_pills()
    draw_game_frame()
    draw_hud()
    draw_hud_score()
end

function gameplay_draw()
    draw_game_playfield()
    --draw_debug_areas()
    draw_hud_score()
    draw_balls()
    draw_bullets()
    draw_laser_explosions()
    draw_paddle()
    draw_bricks_shadow()
    draw_bricks()
    draw_pills()
    draw_active_powerups()
    draw_game_playfield_frame()
end

function gameplay_ready_draw()
    -- draw_background()
    -- draw_left_margin()
    -- draw_game_area()
    -- draw_bricks_shadow()
    -- draw_bricks()
    -- draw_game_frame()
    -- draw_hud()
    -- draw_hud_score()

	draw_game_playfield()
	draw_hud_score()
    draw_bricks_shadow()
    draw_bricks()
    draw_pills()
    draw_active_powerups()
    draw_game_playfield_frame()	
end

function gameplay_update_old()
	local button_pressed=false
	local ball = balls[1]
	--left
	if btn(0) then
		button_pressed = true
		pad.dx =- pad.speed
		if ball.stuck then ball.dx=-d end	
	end
	--right
	if btn(1) then
		button_pressed = true
		pad.dx = pad.speed
		if ball.stuck then ball.dx=d end
	end
	--- Fire laser
	if pad.laser and btnp(5) then
		fire_lasers()
	end

	--- TMP Next level
	if demo_mode and btnp(4) then
		next_level()
	end

		
	if not button_pressed then
		pad.dx = pad.dx/pad.friction
	end	
	
	--pad.x += pad.dx
	--pad.x = mid(GAME_X,pad.x,GAME_X + GAME_WIDTH - pad.width - 1)
	
	update_balls()
	update_bricks()
	update_pills()
	update_powerups()
	update_bullets()
end

function gameplay_update(dt)
    update_paddle(dt)
    update_balls(dt)
    update_pills(dt)
    update_powerups(dt)
    update_bullets(dt)
    update_laser_explosions(dt)
end

function gameplay_keypressed(key)
    if key == "z" and paddle.laser then
        fire_lasers()
    end

    if demo_mode and key == "x" then
		next_level()
        --round = round + 1
        --create_level(round)
    end	
end

gameplay_state = {
    enter = gameplay_enter,
    update = gameplay_update,
    draw = gameplay_draw,
	keypressed = gameplay_keypressed
}

----------------------------------------------------------------------
-- INTRO STATE
----------------------------------------------------------------------
local intro_timer = 0
function intro_enter()
	intro_timer = 2
end

function intro_draw()
	-- Logo
    love.graphics.draw(arkanoid_logo_03, 25, 50, 0, 0.7)
	
	--font_print("",165,180,8)
    local text = "PRESS X KEY TO START"
	print_text(text, SCREEN_WIDTH / 2, 140, ALIGN_CENTER, COLOR_RED)

	print_text(VERSION, SCREEN_WIDTH - 4, SCREEN_HEIGHT - 12, ALIGN_RIGHT, COLOR_DARK_GRAY)

end

function intro_update(dt)
	intro_timer = intro_timer - 1
	
    --- Start Game
	--if btnp(5) then
	--	change_state(round_state)
	--end
	
end

function intro_keypressed(key)
    if key == "x" then
        --start_game()
        change_state(round_state)
    end
end

intro_state = {
    enter = intro_enter,
    update = intro_update,
    draw = intro_draw,
	keypressed = intro_keypressed
}

----------------------------------------------------------------------
-- GAMEOVER STATE
----------------------------------------------------------------------

function gameover_enter()
end

function gameover_draw()
	gameplay_draw()
	local text = "GAME OVER"
	local x = GAME_X + GAME_WIDTH / 2
	local y = GAME_Y + GAME_HEIGHT / 2 + 40

	print_text(text, x, y, ALIGN_CENTER, COLOR_WHITE)
	
end

function gameover_update()
	-- if btnp(5) then
	-- 	start_game()
	-- end
end

function gameover_keypressed(key)
    if key == "x" then
        start_game()
        --change_state(round_state)
    end
end

function gameover_leave()
end

gameover_state = {
    enter = gameover_enter,
    update = gameover_update,
    draw = gameover_draw,
    leave = gameover_leave,
	keypressed = gameover_keypressed
}

----------------------------------------------------------------------
-- GAMECOMPLETED STATE
----------------------------------------------------------------------

function gamecompleted_enter()
end

function gamecompleted_draw()
	love.graphics.clear(palette[COLOR_DARK_BLUE])

	local text = "C O N G R A T U L A T I O N S"
	local x = SCREEN_WIDTH/ 2
	local y = SCREEN_HEIGHT / 2

	print_text(text, x, y, ALIGN_CENTER, COLOR_WHITE)
	--font_print(text, x, y, next_text_color())
end

function gamecompleted_update()
	-- if btnp(5) then
	-- 	start_game()
	-- end
end

function gamecompleted_keypressed(key)
    if key == "x" then
        start_game()
    end
end

gamecompleted_state = {
    enter = gamecompleted_enter,
    update = gamecompleted_update,
    draw = gamecompleted_draw,
	keypressed = gamecompleted_keypressed
}

----------------------------------------------------------------------
-- ROUND STATE
----------------------------------------------------------------------
local round_timer = 0

function round_enter()
	init_level()
	round_timer = 2
end

function round_draw()
	gameplay_ready_draw()
	local text = "ROUND "..round
	local x = GAME_X + (GAME_WIDTH) / 2
	local y = GAME_Y + GAME_HEIGHT / 2 + 40

	--font_print(text, x, y, 7)
	print_text(text, x, y, ALIGN_CENTER, COLOR_WHITE)
	
	text = "READY"
	x = GAME_X + (GAME_WIDTH) / 2	
	y = y + 18
	
	if round_timer < 1 then
		--font_print(text, x, y, 7)
		print_text(text, x, y, ALIGN_CENTER, COLOR_WHITE)
	end
	
end

function round_update(dt)
	
	round_timer = round_timer - dt
	if round_timer <= 0 then
		change_state(gameplay_state)
	end
end

round_state = {
    enter = round_enter,
    update = round_update,
    draw = round_draw
}