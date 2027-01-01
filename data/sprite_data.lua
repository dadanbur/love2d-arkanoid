-- Brick sprite definitions
brick_sprite_data = {

    -- Normal bricks
    white   = { x = 0,  y = 0,  width = 16, height = 8 },
    orange  = { x = 16, y = 0,  width = 16, height = 8 },
    cyan    = { x = 32, y = 0,  width = 16, height = 8 },
    green   = { x = 48, y = 0,  width = 16, height = 8 },

    red     = { x = 0,  y = 8,  width = 16, height = 8 },
    blue    = { x = 16, y = 8,  width = 16, height = 8 },
    violet  = { x = 32, y = 8,  width = 16, height = 8 },
    yellow  = { x = 48, y = 8,  width = 16, height = 8 },

    -- Silver bricks
    silver   = { x = 0,  y = 16, width = 16, height = 8 },
    silver_1 = { x = 0,  y = 16, width = 16, height = 8 },
    silver_2 = { x = 16, y = 16, width = 16, height = 8 },
    silver_3 = { x = 32, y = 16, width = 16, height = 8 },
    silver_4 = { x = 48, y = 16, width = 16, height = 8 },
    silver_5 = { x = 64, y = 16, width = 16, height = 8 },
    silver_6 = { x = 80, y = 16, width = 16, height = 8 },

    -- Gold bricks
    gold   = { x = 0,  y = 24, width = 16, height = 8 },
    gold_1 = { x = 0,  y = 24, width = 16, height = 8 },
    gold_2 = { x = 16, y = 24, width = 16, height = 8 },
    gold_3 = { x = 32, y = 24, width = 16, height = 8 },
    gold_4 = { x = 48, y = 24, width = 16, height = 8 },
    gold_5 = { x = 64, y = 24, width = 16, height = 8 },
    gold_6 = { x = 80, y = 24, width = 16, height = 8 }

}

-- Brick sprite definitions
ball_sprite_data = {

    -- Normal ball
    normal   = { x = 0,  y = 40,  width = 5, height = 4 },
}

-- Paddle sprite definitions
paddle_sprite_data = {

    -- Type 1 - Normal Vaus
    normal = {
        animation = {
            { x = 32, y = 0, width = 32, height = 8 },
            { x = 32, y = 8, width = 32, height = 8 },
            { x = 32, y = 16, width = 32, height = 8 },
            { x = 32, y = 24, width = 32, height = 8 },
            { x = 32, y = 32, width = 32, height = 8 },
            { x = 32, y = 40, width = 32, height = 8 }
        }
    },
    -- Type 2 - Large Vaus
    large = {
        animation = {
            { x = 64, y = 0, width = 48, height = 8 },
            { x = 64, y = 8, width = 48, height = 8 },
            { x = 64, y = 16, width = 48, height = 8 },
            { x = 64, y = 24, width = 48, height = 8 },
            { x = 64, y = 32, width = 48, height = 8 },
            { x = 64, y = 40, width = 48, height = 8 }
        }
    },  
    -- Type 3 - Laser Vaus
    laser = {
        animation = {
            { x = 144, y = 0, width = 32, height = 8 },
            { x = 144, y = 8, width = 32, height = 8 },
            { x = 144, y = 16, width = 32, height = 8 },
            { x = 144, y = 24, width = 32, height = 8 },
            { x = 144, y = 32, width = 32, height = 8 },
            { x = 144, y = 40, width = 32, height = 8 }        
        }
    },  
    -- Creation animation
    creation = {
        animation = {
            { x = 0, y = 0,  width = 32, height = 8 },
            { x = 0, y = 8,  width = 32, height = 8 },
            { x = 0, y = 16, width = 32, height = 8 },
            { x = 0, y = 24, width = 32, height = 8 },
            { x = 0, y = 32, width = 32, height = 8 }
        }
    },      
}

-- Laser Bullets Sprite
laser_sprite_data = { 
    bullet = { x = 152, y = 48, width = 3, height = 8 },
    explosion = {
        animation = {
            { x = 152, y = 64, width = 3, height = 3 }, -- frame 1
            { x = 153, y = 56, width = 4, height = 3 }  -- frame 2
        }
        }     
}

-- Paddle sprite definitions
powerup_sprite_data = {

    -- Slow
    slow = {
        animation = {
            { x = 0,   y = 0, width = 16, height = 7 },
            { x = 16,  y = 0, width = 16, height = 7 },
            { x = 32,  y = 0, width = 16, height = 7 },
            { x = 48,  y = 0, width = 16, height = 7 },
            { x = 64,  y = 0, width = 16, height = 7 },
            { x = 80,  y = 0, width = 16, height = 7 },
            { x = 96,  y = 0, width = 16, height = 7 },
            { x = 112, y = 0, width = 16, height = 7 },         
        }
    },
    -- Slow
    catch = {
        animation = {
            { x = 0,   y = 8, width = 16, height = 7 },
            { x = 16,  y = 8, width = 16, height = 7 },
            { x = 32,  y = 8, width = 16, height = 7 },
            { x = 48,  y = 8, width = 16, height = 7 },
            { x = 64,  y = 8, width = 16, height = 7 },
            { x = 80,  y = 8, width = 16, height = 7 },
            { x = 96,  y = 8, width = 16, height = 7 },
            { x = 112, y = 8, width = 16, height = 7 },         
        }
    }, 
    -- Laser
    laser = {
        animation = {
            { x = 0,   y = 16, width = 16, height = 7 },
            { x = 16,  y = 16, width = 16, height = 7 },
            { x = 32,  y = 16, width = 16, height = 7 },
            { x = 48,  y = 16, width = 16, height = 7 },
            { x = 64,  y = 16, width = 16, height = 7 },
            { x = 80,  y = 16, width = 16, height = 7 },
            { x = 96,  y = 16, width = 16, height = 7 },
            { x = 112, y = 16, width = 16, height = 7 },         
        }
    },
    -- Enlarge
    enlarge = {
        animation = {
            { x = 0,   y = 24, width = 16, height = 7 },
            { x = 16,  y = 24, width = 16, height = 7 },
            { x = 32,  y = 24, width = 16, height = 7 },
            { x = 48,  y = 24, width = 16, height = 7 },
            { x = 64,  y = 24, width = 16, height = 7 },
            { x = 80,  y = 24, width = 16, height = 7 },
            { x = 96,  y = 24, width = 16, height = 7 },
            { x = 112, y = 24, width = 16, height = 7 },         
        }
    },     
    -- Disruption
    disruption = {
        animation = {
            { x = 0,   y = 32, width = 16, height = 7 },
            { x = 16,  y = 32, width = 16, height = 7 },
            { x = 32,  y = 32, width = 16, height = 7 },
            { x = 48,  y = 32, width = 16, height = 7 },
            { x = 64,  y = 32, width = 16, height = 7 },
            { x = 80,  y = 32, width = 16, height = 7 },
            { x = 96,  y = 32, width = 16, height = 7 },
            { x = 112, y = 32, width = 16, height = 7 },         
        }
    },                  
    -- Break
    pbreak = {
        animation = {
            { x = 0,   y = 40, width = 16, height = 7 },
            { x = 16,  y = 40, width = 16, height = 7 },
            { x = 32,  y = 40, width = 16, height = 7 },
            { x = 48,  y = 40, width = 16, height = 7 },
            { x = 64,  y = 40, width = 16, height = 7 },
            { x = 80,  y = 40, width = 16, height = 7 },
            { x = 96,  y = 40, width = 16, height = 7 },
            { x = 112, y = 40, width = 16, height = 7 },         
        }
    },       
    -- Player
    player = {
        animation = {
            { x = 0,   y = 48, width = 16, height = 7 },
            { x = 16,  y = 48, width = 16, height = 7 },
            { x = 32,  y = 48, width = 16, height = 7 },
            { x = 48,  y = 48, width = 16, height = 7 },
            { x = 64,  y = 48, width = 16, height = 7 },
            { x = 80,  y = 48, width = 16, height = 7 },
            { x = 96,  y = 48, width = 16, height = 7 },
            { x = 112, y = 48, width = 16, height = 7 },         
        }
    },       
}