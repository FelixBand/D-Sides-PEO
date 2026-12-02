function onCreatePost()
    setTimeBarColors('ea97c3', '000000')

    makeLuaSprite('overlay1', 'backgrounds/week3/purple_mult', 0, 0)
    addLuaSprite('overlay1', false)
    setGraphicSize('overlay1', 1280, 720, true)
    setBlendMode('overlay1', 'ADD')
    setProperty('overlay1.alpha', 0.125)
    setObjectCamera('overlay1', 'camHUD')

    makeLuaSprite('overlay2', 'backgrounds/week3/purple_mult', 0, 0)
    addLuaSprite('overlay2', false)
    setGraphicSize('overlay2', 1280, 720, true)
    setBlendMode('overlay2', 'MULTIPLY')
    setProperty('overlay2.alpha', 0.5)
    setObjectCamera('overlay2', 'camHUD')
end

function onUpdate()
    setProperty('overlay1.alpha',(getSongPosition() / songLength) * 0.125)
    setProperty('overlay2.alpha',(getSongPosition() / songLength) * 0.5)
end