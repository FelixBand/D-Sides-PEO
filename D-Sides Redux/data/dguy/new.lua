function onCreatePost()
    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getProperty('unspawnNotes['..i..'].animation.name'):find('holdend') then
            setProperty('unspawnNotes['..i..'].offset.x', 23)
        end

        if getPropertyFromGroup("unspawnNotes", i, "isSustainNote") and getPropertyFromGroup('unspawnNotes', i, 'noteData') ~= 3 then
            setPropertyFromGroup('unspawnNotes', i, 'offsetX', 40)
        end
    end

    setProperty('timeBar.visible', false)
    setProperty('timeTxt.visible', false)

    setProperty('introSoundsSuffix', '-ourple')

    loadGraphic('healthBar.bg', 'ourple hud/healthBar')
    scaleObject('healthBar.bg', 1.1, 0.65, false)
    setProperty('healthBar.bg.offset.x', -35)
    setProperty('healthBar.bg.offset.y', -5)

    setProperty('scoreTxt.alpha', 0)

    setPropertyFromClass('states.PlayState', 'stageUI', 'ourp')

    makeLuaSprite('pez1', 'ourple hud/pizza', 835, 570)
    setObjectCamera('pez1', 'camHUD')
    addLuaSprite('pez1', false)

    makeLuaSprite('pez2', 'ourple hud/pizza', 290, 570)
    setObjectCamera('pez2', 'camHUD')
    addLuaSprite('pez2', false)

    setProperty('grpHoldSplashes.visible', false)
end

function onBeatHit()
    if curBeat % 2 == 0 then
        setProperty('iconP2.flipX', true)
    else
        setProperty('iconP2.flipX', false)
    end
end

function onUpdatePost()
    setProperty('iconP1.x', 835)
    setProperty('iconP2.x', 290)
end