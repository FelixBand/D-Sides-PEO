function onSectionHit()
    if curStep < 384 or curStep >= 655 then
        if not mustHitSection then
            setProperty('defaultCamZoom', 0.8)
            setProperty('camFollow.x', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))))
            setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))
        else
            setProperty('defaultCamZoom', 0.65)
            setProperty('camFollow.x', mustHitSection and getMidpointX('boyfriend')-getProperty('boyfriend.cameraPosition[0]')+getProperty('boyfriendCameraOffset[0]')-100 or getMidpointX('dad')+getProperty('dad.cameraPosition[0]')+getProperty('opponentCameraOffset[0]')+150)
            setProperty('camFollow.y', mustHitSection and getMidpointY('boyfriend')+getProperty('boyfriend.cameraPosition[1]')+getProperty('boyfriendCameraOffset[1]')-100 or getMidpointY('dad')+getProperty('dad.cameraPosition[1]')+getProperty('opponentCameraOffset[1]')-100)
        end
    end
end

function onCreate()
    createInstance('arrows', 'objects.Character', {getProperty('dadGroup.x') + 300, getProperty('dadGroup.y') + 100, 'arrows', false})
	addInstance('arrows', true)
end

function onUpdate(elapsed)
    if getProperty('arrows.animation.finished') then
        setProperty('arrows.alpha', 0.001)
    else
        setProperty('arrows.alpha', 1)
    end
end

function opponentNoteHit(i,d,t,s)
    if t == '' then
        playAnim('arrows', getProperty('singAnimations['..d..']'), true)
    end
end

function onCreatePost()
    setTimeBarColors('f9785f', '000000')

    setProperty('camZooming', true)
end

function onStepHit()
    if curStep == 358 then
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') - 0.2)
    end

    if curStep == 345 then
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.2)
    end
end