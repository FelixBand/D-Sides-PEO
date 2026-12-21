types = {}
shoot = {}

function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Accelerant Gun' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'UI/game/notes/accel/shot')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
            setProperty('unspawnNotes['..i..'].rgbShader.enabled', false)
        end
    end

    makeLuaSprite('white', nil, 0, 0)
    makeGraphic('white', 1280, 720, 'ffffff')
    addLuaSprite('white', false)
    setObjectCamera('white', 'camHUD')
    setProperty('white.blend', 0)
    setProperty('white.alpha', 0.001)

    makeLuaSprite('blue', nil, 0, 0)
    makeGraphic('blue', 1280, 720, '00ffff')
    addLuaSprite('blue', false)
    setObjectCamera('blue', 'camHUD')
    setProperty('blue.blend', 0)
    setProperty('blue.alpha', 0.001)

    for i = 0, getPropertyFromClass('objects.Note','maniaKeys') - 1 do
        if string.find(getProperty('singAnimations['..i..']'), "LEFT") then
            table.insert(types, 'sing_dodgeLEFT')
            table.insert(shoot, 'sing_shootLEFT')
        elseif string.find(getProperty('singAnimations['..i..']'), "DOWN") then
            table.insert(types, 'sing_dodgeDOWN')
            table.insert(shoot, 'sing_shootDOWN')
        elseif string.find(getProperty('singAnimations['..i..']'), "UP") or string.find(getProperty('singAnimations['..i..']'), "ODD") then
            table.insert(types, 'sing_dodgeUP')
            table.insert(shoot, 'sing_shootUP')
        elseif string.find(getProperty('singAnimations['..i..']'), "RIGHT") then
            table.insert(types, 'sing_dodgeRIGHT')
            table.insert(shoot, 'sing_shootRIGHT')
        end
    end
end

function noteMiss(i, d, t, s)
    if t == 'Accelerant Gun' then
        addHealth('-0.25')
    end
end

function goodNoteHit(i, d, t, s)
    if t == 'Accelerant Gun' then
        triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"sing_dodgeLEFT"}) and types[d + 1] or 'dodge', 'BF')
    end
end

poop = 1

function opponentNoteHit(i, d, t, s)
    if t == 'Accelerant Gun' then
        triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"sing_dodgeLEFT"}) and types[d + 1] or 'dodge', 'BF')

        triggerEvent('Play Animation', callMethod("dad.animation.exists", {"sing_shootDOWN"}) and shoot[d + 1] or 'shoot', 'Dad')
        
        triggerEvent('Add Camera Zoom', 0.0625 / 4, 0)
        cancelTween('camGame')
        setProperty('camGame.angle', poop * 4)
        poop = poop * - 1
        doTweenAngle('camGame', 'camGame', 0, 2 * (stepCrochet / 1000), 'quartOut')

        setProperty('white.alpha', 0.3)
        doTweenAlpha('white', 'white', 0.001, 0.4)

        setProperty('blue.alpha', 0.1)
        doTweenAlpha('blue', 'blue', 0.001, 0.4)
    end
end