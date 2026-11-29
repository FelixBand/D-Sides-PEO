function onSectionHit()
    if gfSection then
        setProperty('defaultCamZoom', 0.8)
    else
        setProperty('defaultCamZoom', 0.65)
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
end

function onStepHit()
    if curStep == 358 then
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') - 0.2)
    end

    if curStep == 345 then
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.2)
    end
end