function create_brick(data, col, row, bricks_y)

    table.insert(bricks, {
        x = BRICKS_X + (col - 1) * (BRICK_WIDTH + BRICK_SPACING_X),
        y = bricks_y + (row - 1) * (BRICK_HEIGHT + BRICK_SPACING_Y),
        width = BRICK_WIDTH,
        height = BRICK_HEIGHT,
        sprite = data.sprite,
        col = data.col,
        type = data.type,
        score = data.score,
        hits = data.hits,
        flash = false,
        flash_frame = 1,
        flash_timer = 0,
        alive = true
    })

end

function check_bullet_bricks(bullet)
    for _, brick in ipairs(bricks) do
        if brick.alive and check_collision(bullet, brick) then
            damage_brick(brick)
            --play_sfx("hit_brick")

            if brick.type == 9 or brick.type == 10 then
                brick.flash = true
            end

            return true
        end
    end

    return false
end