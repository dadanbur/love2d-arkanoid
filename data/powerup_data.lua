POWERUP_DROP_CHANCE = 0.12
POWERUP_DEMO_DROP_CHANCE = 0.12

POWERUP_NONE			= 0
POWERUP_SLOW			= 1
POWERUP_CATCH			= 2
POWERUP_LASER			= 3
POWERUP_ENLARGE		    = 4
POWERUP_DISRUPTION	    = 5
POWERUP_BREAK			= 6
POWERUP_PLAYER			= 7
POWERUP_MEGA			= 8
POWERUP_DEMO			= POWERUP_LASER

-- Random power-up selection
powerup_ids = {
    POWERUP_SLOW,
    POWERUP_CATCH,
    POWERUP_LASER,
    POWERUP_ENLARGE,
    POWERUP_DISRUPTION,
    POWERUP_BREAK,
    POWERUP_PLAYER,
 }

powerup_types = {
    [POWERUP_SLOW] = { 
        type = POWERUP_SLOW,
        name = "SLOW",
        text = "SPEED DOWN",
        label = "S",
        color = 4,
        sprite = "slow"
    },

    [POWERUP_CATCH] = {
        type = POWERUP_CATCH,
        name = "CATCH",
        text = "CATCH",
        label = "C",
        color = 5,
        sprite = "catch"
    },

    [POWERUP_LASER] = {
        type = POWERUP_LASER,
        name = "LASER",
        text = "LASER",
        label = "L",
        color = COLOR_RED,
        sprite = "laser"
    },

    [POWERUP_ENLARGE] = {
        type = POWERUP_ENLARGE,
        name = "ENLARGE",
        text = "ENLARGE",
        label = "E",
        color = 12,
        sprite = "enlarge"
    },    

    [POWERUP_DISRUPTION] = {
        type = POWERUP_DISRUPTION,
        name = "DISRUPTION",
        text = "DISRUPTION",
        label = "D",
        color = 6,
        sprite = "disruption"
    },

    [POWERUP_PLAYER] = {
        type = POWERUP_PLAYER,
        name = "PLAYER",
        text = "PLAYER",
        label = "P",
        color = 13,
        sprite = "player"
    },

    [POWERUP_BREAK] = {
        type = POWERUP_BREAK,
        name = "BREAK",
        text = "BREAK",
        label = "B",
        color = 30,
        sprite = "pbreak"
    },
    
    [POWERUP_MEGA] = {
        type = POWERUP_MEGA,
        name = "MEGA",
        text = "MEGA BALL",
        label = "M",
        color = 2,
        sprites = {120,121,122,123,124,125,126,127}
    },






      
}