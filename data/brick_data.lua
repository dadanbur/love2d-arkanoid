-- Brick identifiers
BRICK_EMPTY     = "0"
BRICK_WHITE		= "1"
BRICK_ORANGE	= "2"
BRICK_CYAN		= "3"
BRICK_GREEN		= "4"
BRICK_RED		= "5"
BRICK_BLUE		= "6"
BRICK_VIOLET	= "7"
BRICK_YELLOW	= "8"
BRICK_SILVER	= "S"
BRICK_GOLD		= "G"

-- Brick types
brick_types = {
    [BRICK_WHITE]   = { sprite = "white", col = 1,  type = 1,  score = 50,  hits = 1 }, -- White
    [BRICK_ORANGE]  = { sprite = "orange", col = 3,  type = 2,  score = 60,  hits = 1 }, -- Orange
    [BRICK_CYAN]    = { sprite = "cyan", col = 6,  type = 3,  score = 70,  hits = 1 }, -- Cyan
    [BRICK_GREEN]   = { sprite = "green", col = 5,  type = 4,  score = 90,  hits = 1 }, -- Green
    [BRICK_RED]     = { sprite = "red", col = 2,  type = 5,  score = 100, hits = 1 }, -- Red
    [BRICK_BLUE]    = { sprite = "blue", col = 6,  type = 6,  score = 100, hits = 1 }, -- Blue
    [BRICK_VIOLET]  = { sprite = "violet", col = 7,  type = 7,  score = 100, hits = 1 }, -- Violet
    [BRICK_YELLOW]  = { sprite = "yellow", col = 4,  type = 8,  score = 50,  hits = 1 }, -- Yellow
    [BRICK_SILVER]  = { sprite = "silver", col = 12, type = 9,  score = 50,  hits = 2 }, -- Silver
    [BRICK_GOLD]    = { sprite = "gold", col = 15, type = 10, score = 0,   hits = -1 }  -- Gold
}