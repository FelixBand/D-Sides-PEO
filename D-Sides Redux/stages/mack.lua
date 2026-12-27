function onCreate()
    makeLuaSprite('window', 'backgrounds/ourple/lore/lore_normal_bg_windowcolor', -238, -321)
    setScrollFactor('window', 1, 1)
    addLuaSprite('window', false)
    scaleObject('window', 0.625, 0.625)

    makeLuaSprite('bg1', 'backgrounds/ourple/lore/lore_broken_bg', -238, -321)
    setScrollFactor('bg1', 1, 1)
    addLuaSprite('bg1', false)
    scaleObject('bg1', 0.625, 0.625)

    makeLuaSprite('bg2', 'backgrounds/ourple/lore/lore_normal_bg_window', -238, -321)
    setScrollFactor('bg2', 1, 1)
    addLuaSprite('bg2', false)
    scaleObject('bg2', 0.625, 0.625)

    makeAnimatedLuaSprite('bub', 'backgrounds/ourple/lore/speech', 850, -220)
    addAnimationByPrefix('bub', 'loop', 'Bubble_Loop', 24, true)
    addAnimationByPrefix('bub', 'intro1', 'Intro1', 24, true)
    addAnimationByPrefix('bub', 'intro2', 'Intro2', 24, true)
    addAnimationByPrefix('bub', 'intro3', 'Intro3', 24, true)
    addAnimationByPrefix('bub', 'run', 'Run', 24, true)
    addAnimationByPrefix('bub', 'appear', 'Bubble Appear', 24, false)
    addLuaSprite('bub', true)
    scaleObject('bub', 0.625 * 1.5, 0.625 * 1.5)
    setProperty('bub.alpha', 0.001)
end

function onStepHit()
    if curStep == 1544 then
        setProperty('bub.alpha', 1)
        playAnim('bub', 'appear', true)
        runTimer('appear', 0.25)
    end

    if curStep == 1600 then
        playAnim('bub', 'intro2', true)
    end

    if curStep == 1664 then
        playAnim('bub', 'intro2', true)
    end

    if curStep == 1728 then
        playAnim('bub', 'run', true)
    end

    if curStep == 1776 then
        setProperty('bub.alpha', 0.001)
        setProperty('bg2.alpha', 0.001)
    end

    if curStep == 2048 then
        setProperty('camFollow.x', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))))
        setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))
    end
end

function onTimerCompleted(tag)
    if tag == 'appear' then
        playAnim('bub', 'intro1', true)
    end
end