-- Audio assets
audio = {}

-- Load all audio resources
function load_audio()

    -- Sound effects
    audio.sfx = {}

    audio.sfx.hit_wall = love.audio.newSource(
        "assets/audio/sfx_01.wav", "static"
    )

    audio.sfx.fire_lasers = love.audio.newSource(
        "assets/audio/sfx_03.wav", "static"
    )    

    audio.sfx.hit_paddle = love.audio.newSource(
        "assets/audio/sfx_06.wav", "static"
    )

    audio.sfx.hit_brick = love.audio.newSource(
        "assets/audio/sfx_07.wav", "static"
    )

end


-- Play a sound effect
function play_sfx(name)

    local sound = audio.sfx[name]

    if sound then
        sound:stop()
        sound:play()
    end

end