function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GunshotNote' then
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
end

function noteMiss(i, d, t, s)
    if t == 'GunshotNote' then
        addHealth('-0.25')
    end
end

types = {'sing_dodgeLEFT', 'sing_dodgeDOWN', 'sing_dodgeUP', 'sing_dodgeRIGHT'}
shoot = {'sing_shootLEFT', 'sing_shootDOWN', 'sing_shootUP', 'sing_shootRIGHT'}

function goodNoteHit(i, d, t, s)
    if t == 'GunshotNote' then
        triggerEvent('Play Animation', types[d + 1], 'BF')
    end
end

poop = 1

function opponentNoteHit(i, d, t, s)
    if t == 'GunshotNote' then
        triggerEvent('Play Animation', types[d + 1], 'BF')
        triggerEvent('Play Animation', shoot[d + 1], 'Dad')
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