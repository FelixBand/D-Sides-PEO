function onCreate()
    makeAnimatedLuaSprite('sky', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -500)
    addAnimationByPrefix('sky', 'idle', 'week_3sky', 24, false)
    addLuaSprite('sky', false)
    scaleObject('sky', 1.4, 1.4)
    setScrollFactor('sky', 0.1, 0.1)

    makeAnimatedLuaSprite('bg', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -500)
    addAnimationByPrefix('bg', 'idle', 'week_3buildings_2', 24, false)
    addLuaSprite('bg', false)
    scaleObject('bg', 1.4, 1.4)
    setScrollFactor('bg', 0.3, 0.3)

    makeAnimatedLuaSprite('bg1', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -500)
    addAnimationByPrefix('bg1', 'idle', 'build_week3', 24, false)
    addLuaSprite('bg1', false)
    scaleObject('bg1', 1.4, 1.4)
    setScrollFactor('bg1', 0.4, 0.4)

    makeAnimatedLuaSprite('bg2', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -500 - (songName == 'Blammed' and -200 or 100))
    addAnimationByPrefix('bg2', 'idle', 'week_3streets', 24, false)
    addLuaSprite('bg2', false)
    scaleObject('bg2', 1.4, 1.4)
    setScrollFactor('bg2', 0.65, 0.65)

    makeAnimatedLuaSprite('bg3', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -441 + (songName == 'Blammed' and 200 or 0))
    addAnimationByPrefix('bg3', 'idle', 'week_3lights', 24, false)
    addLuaSprite('bg3', false)
    scaleObject('bg3', 1.4, 1.4)
    setScrollFactor('bg3', 0.9, 0.9)

    makeLuaSprite('overlay3', 'backgrounds/week3/purple_mult2', -500, -600)
    addLuaSprite('overlay3', false)
    setGraphicSize('overlay3', 2400, 2000, true)
    setBlendMode('overlay3', 'add')
    setScrollFactor('overlay3', 0, 0)
    screenCenter('overlay3')
    setProperty('overlay3.alpha', 0.001)

    makeAnimatedLuaSprite('bg4', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -441 - (songName == 'Blammed' and -835 or -65))
    addAnimationByPrefix('bg4', 'idle', 'week_3floor', 24, false)
    addLuaSprite('bg4', false)
    scaleObject('bg4', 1.4, 1.4)
    setScrollFactor('bg4', 1, 1)

    makeAnimatedLuaSprite('bg5', songName ~= 'Blammed' and 'backgrounds/week3/week3' or 'backgrounds/week3/week3dark', -800, -441 - (songName == 'Blammed' and 835 or 0))
    addAnimationByPrefix('bg5', 'idle', 'week_3props', 24, false)
    addLuaSprite('bg5', false)
    scaleObject('bg5', 1.4, 1.4)
    setScrollFactor('bg5', 1, 1)

    if songName ~= 'Pico' then
        makeAnimatedLuaSprite('who', 'backgrounds/week3/props', -50, 380)
        addAnimationByPrefix('who', 'idle', 'CyclopsIdle', 24, false)
        addLuaSprite('who', false)

        makeAnimatedLuaSprite('alu', 'backgrounds/week3/props', 1180, 425)
        addAnimationByPrefix('alu', 'idle', 'AlucardIdle', 24, false)
        addLuaSprite('alu', false)

        makeAnimatedLuaSprite('nen', 'backgrounds/week3/props', 250, 450)
        addAnimationByIndices('nen', 'danceLeft', 'NeneIdle', '0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13', 24, false)
        addAnimationByIndices('nen', 'danceRight', 'NeneIdle', '14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27', 24, false)
        addLuaSprite('nen', false)

        makeAnimatedLuaSprite('dar', 'backgrounds/week3/props', 910, 465)
        addAnimationByPrefix('dar', 'idle', 'DarnellIdle', 24, false)
        addLuaSprite('dar', false)
    end

    if songName ~= 'Blammed' then
        makeAnimatedLuaSprite('lg', 'backgrounds/week3/week3', -800, -450)
        addAnimationByPrefix('lg', 'idle', 'week_3overlay', 24, false)
        addLuaSprite('lg', true)
        scaleObject('lg', 1.4, 1.4)
        setScrollFactor('lg', 1, 1)
        setBlendMode('lg', 'MULTIPLY')
    end
end

function onCreatePost()
    if songName ~= 'Pico' then
        setObjectOrder('nen', getObjectOrder('gfGroup'))
        setObjectOrder('dar', getObjectOrder('gfGroup') + 1)

        if songName ~= 'Philly Nice' then
            makeAnimatedLuaSprite('blam', 'backgrounds/week3/blam', 200, 210)
            addAnimationByPrefix('blam', 'idle', 'New animation', 24, false)
            addLuaSprite('blam', false)
            setProperty('blam.alpha', 0.001)
        end
    end
end

blammed_lights = false

function onBeatHit()
    if songName ~= 'Pico' then
        if curBeat % 2 == 0 then
            playAnim('who', 'idle')
            playAnim('alu', 'idle')
            playAnim('nen', 'danceLeft')
            playAnim('dar', 'idle')
        else
            playAnim('nen', 'danceRight')
        end
    end

    if songName == 'Blammed' and blammed_lights then
        blammed_light()
    end

    if curBeat == 240 and songName == 'Blammed' then
        setProperty('sky.alpha', 0.001)
        setProperty('bg.alpha', 0.001)
        setProperty('bg1.alpha', 0.001)
        setProperty('bg2.alpha', 0.001)
        setProperty('bg3.alpha', 0.001)
        setProperty('bg4.alpha', 0.001)
        setProperty('bg5.alpha', 0.001)
        setProperty('overlay3.alpha', 0.001)
        setProperty('who.alpha', 0.001)
        setProperty('alu.alpha', 0.001)
        setProperty('nen.alpha', 0.001)
        setProperty('dar.alpha', 0.001)

        playAnim('blam', 'idle')
        setProperty('blam.alpha', 1)

        setProperty('camFollow.x', 845)
        setProperty('camFollow.y', 745)
        setProperty('isCameraOnForcedPos', true)
        callMethod("camGame.snapToTarget", {})
        setProperty('defaultCamZoom', 0.65)
        doTweenZoom('zoom', 'camGame', 0.65, 0.325)
    end
end

function blammed_light()
    cancelTween('overlay3')
    setProperty('overlay3.alpha', 0.9)
    doTweenAlpha('overlay3', 'overlay3', 0, 0.625)
end

function onEvent(n,v1,v2)
    if n == 'Song Events' and v1 == 'Blammed Lights' then
        blammed_light()
        blammed_lights = not blammed_lights
    end
end

function onCountdownTick(t)
    if t % 2 == 0 then
        playAnim('who', 'idle')
        playAnim('alu', 'idle')
        playAnim('nen', 'danceLeft')
        playAnim('dar', 'idle')
    else
        playAnim('nen', 'danceRight')
    end
end