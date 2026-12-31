----------------------------------------------------------------------
-- COLORS
----------------------------------------------------------------------

-- Color constants
COLOR_BLACK = 0
COLOR_WHITE = 1
COLOR_RED = 2
COLOR_ORANGE = 3
COLOR_YELLOW = 4
COLOR_GREEN = 5
COLOR_BLUE = 6
COLOR_VIOLET = 7
COLOR_PINK = 8
COLOR_LIGHT_PEACH = 9
COLOR_BROWN = 10
COLOR_DARK_BROWN = 11
COLOR_LIGHT_GRAY = 12
COLOR_DARK_GRAY = 13
COLOR_LIGHT_RED = 14
COLOR_PEACH = 15
COLOR_DARK_BLUE = 16


-- Color palette
palette = {
    [COLOR_BLACK]       = {0.000, 0.000, 0.000},
    [COLOR_WHITE]       = {1.000, 1.000, 1.000},
    [COLOR_RED]         = {1.000, 0.000, 0.000},
    [COLOR_ORANGE]      = {1.000, 0.565, 0.000},
    [COLOR_YELLOW]      = {1.000, 1.000, 0.000},
    [COLOR_GREEN]       = {0.000, 1.000, 0.000},
    [COLOR_BLUE]        = {0.000, 0.439, 1.000},
    [COLOR_DARK_BLUE]   = {0.114, 0.169, 0.325},
    [COLOR_VIOLET]      = {1.000, 0.000, 1.000},
    [COLOR_PINK]        = {0.902, 0.420, 0.604},
    [COLOR_LIGHT_PEACH] = {0.910, 0.710, 0.549},
    [COLOR_BROWN]       = {0.341, 0.231, 0.188},
    [COLOR_DARK_BROWN]  = {0.537, 0.345, 0.239},
    [COLOR_LIGHT_GRAY]  = {0.620, 0.620, 0.620},
    [COLOR_DARK_GRAY]   = {0.400, 0.400, 0.400},
    [COLOR_LIGHT_RED]   = {0.910, 0.353, 0.271},
    [COLOR_PEACH]       = {0.937, 0.631, 0.420}
}

-- Set drawing color
function set_color(color)
    love.graphics.setColor(palette[color])
end