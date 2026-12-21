function onCreate()
    setProperty('skipCountdown', true)
end

function onCreatePost()
    setTimeBarColors('307678', '000000')

    setProperty('camGame.zoom', 1.5)
    setProperty('camHUD.alpha', 0)

    setProperty('camFollow.y', getProperty('camFollow.y') - 400)
    setProperty('isCameraOnForcedPos', true)

    makeLuaSprite('black', '', 0, 0)
    makeGraphic('black', 1290, 730, '000000')
    addLuaSprite('black', false)
    setObjectCamera('black', 'camOther')
end

function onSongStart()
    doTweenZoom('camGame', 'camGame', 0.55, 5, 'quartOut')
    doTweenY('camFollow', 'camFollow', getProperty('camFollow.y') + 400, 5, 'quartOut')
    doTweenAlpha('black', 'black', 0, 6)

    runTimer('zooming', 4.5)
    runTimer('start', 8)
end

function onTimerCompleted(tag)
    if tag == 'zooming' then
        setProperty('camZooming', true)
    end

    if tag == 'start' then
        setProperty('isCameraOnForcedPos', false)
        doTweenAlpha('camHUD', 'camHUD', 1, 1.5)
    end
end

function onStepHit()
    if curStep == 1920 then
        doTweenAlpha('camHUD', 'camHUD', 1, 5)
    end
end