function onCreate()
    makeAnimatedLuaSprite('bg', 'backgrounds/week1', -745, -320)
    if songName == 'Dad Battle' or songName == 'Bobos Chicken' then
        addAnimationByPrefix('bg', 'idle', 'dark', 24, true)
    else
        addAnimationByPrefix('bg', 'idle', 'week_1', 24, true)
    end
    addLuaSprite('bg', false)
    scaleObject('bg', 1.3, 1)

    makeAnimatedLuaSprite('light', 'backgrounds/week1', -630, -270)
    addAnimationByPrefix('light', 'idle', 'BRIGHTLIGHTS', 24, false)
    scaleObject('light', 1.2, 1.2)
    setBlendMode('light', 'ADD')
    setProperty('light.alpha', 0.05)
    addLuaSprite('light', true)

    if songName == 'Dad Battle' or songName == 'Bobos Chicken' then
        makeAnimatedLuaSprite('audience', 'backgrounds/week1', -300, songName == 'Bobos Chicken' and 730 or 1330 )
        addAnimationByPrefix('audience', 'cheer', 'AudienceCheer', 24, false)
        addAnimationByPrefix('audience', 'idle', 'Audience0', 24, true)
        addLuaSprite('audience', true)
        setScrollFactor('audience', 1.07, 0.9)
    end

    if songName == 'Tutorial Redux' then
        makeAnimatedLuaSprite('speak1', 'backgrounds/speakers', 300, -900)
        addAnimationByPrefix('speak1', 'idle', 'BGSpeaker0', 24, false)
        addLuaSprite('speak1', false)

        makeAnimatedLuaSprite('speak2', 'backgrounds/speakers', 1250, -900)
        addAnimationByPrefix('speak2', 'idle', 'BGSpeaker2', 24, false)
        addLuaSprite('speak2', false)
    end
end

function onStepHit()
    if songName == 'Tutorial Redux' then
        if curStep == 368 then
            doTweenY('speak1', 'speak1', -400, 2.3, 'circInOut')
            doTweenY('speak2', 'speak2', -400, 2.3, 'circInOut')
        end

        if curStep == 512 or curStep == 688 then
            triggerEvent('Camera Follow Pos',getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))),getMidpointY('gf') + (getProperty('gf.cameraPosition[1]') + (getProperty('girlfriendCameraOffset[1]'))))
        end

        if curStep == 544 then
            triggerEvent('Camera Follow Pos', '', '')
        end
    end
end

function onBeatHit()
    if songName == 'Tutorial Redux' then
        playAnim('speak1', 'idle', true)
        playAnim('speak2', 'idle', true)
    end
end