ALIGN_LEFT   = 1
ALIGN_CENTER = 2
ALIGN_RIGHT  = 3

-- Print aligned text
--function print_text(text, x, y, align, color, font)
function print_text(text, x, y, align, color)

    -- Default parameters
    align = align or ALIGN_LEFT
    color = color or COLOR_WHITE

    -- Save current graphics state
    local previous_color = {love.graphics.getColor()}
    --local previous_font = love.graphics.getFont()

    -- Set drawing color
    local rgb = palette[color]
    love.graphics.setColor(rgb[1], rgb[2], rgb[3])

    -- Set font if provided
    --if font then
    --    love.graphics.setFont(font)
    --end

    -- Calculate horizontal position
    local text_width = love.graphics.getFont():getWidth(text)

    if align == ALIGN_CENTER then
        x = x - text_width / 2
    elseif align == ALIGN_RIGHT then
        x = x - text_width
    end

    -- Draw text
    love.graphics.print(text, x, y)

    -- Restore graphics state
    love.graphics.setColor(previous_color)
    --love.graphics.setFont(previous_font)

end