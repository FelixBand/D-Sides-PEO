function onCreate()
    setProperty('skipCountdown', true)

    makeLuaSprite('black', '', 0, 0)
    makeGraphic('black', 1290, 730, '000000')
    addLuaSprite('black', false)
    setObjectCamera('black', 'camOther')

    setProperty('camHUD.alpha', 0.001)
end

function onCreatePost()
    setTimeBarColors('a80134', '000000')

    setProperty('camFollow.y', getProperty('camFollow.y') - 150)
end

function onSongStart()
    setProperty('isCameraOnForcedPos', true)

    setProperty('camGame.zoom', getProperty('camGame.zoom') + 2.75)

    doTweenAlpha('black', 'black', 0, 5.5)

    runTimer('start', 1, 1)

    doTweenY('camFollow', 'camFollow', getProperty('camFollow.y') + 150, 9, 'smootherStepOut')
end

function onTimerCompleted(tag)
    if tag == 'start' then
        doTweenZoom('camGame', 'camGame', getProperty('defaultCamZoom') * 1.5, 8, 'quartInOut')
    end

    if tag == 'end' then
        triggerEvent('Play Animation', 'laugh-loop', 'BF')
        triggerEvent('Play Animation', 'ending-loop', 'Dad')
        triggerEvent('Play Animation', 'ending-loop', 'GF')
    end
end

function onEvent(n,v1,v2)
    if n == 'Song Events' and v1 == 'Ending' then
        triggerEvent('Play Animation', 'laugh', 'BF')
        triggerEvent('Play Animation', 'ending', 'Dad')
        triggerEvent('Play Animation', 'ending', 'GF')

        runTimer('end', 2, 1)
    end
end