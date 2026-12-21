types = {}

function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GunshotNote' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'UI/game/notes/bullet/bull')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end

    for i = 0, getPropertyFromClass('objects.Note','maniaKeys') - 1 do
        if string.find(getProperty('singAnimations['..i..']'), "LEFT") then
            table.insert(types, 'sing_dodgeLEFT')
        elseif string.find(getProperty('singAnimations['..i..']'), "DOWN") then
            table.insert(types, 'sing_dodgeDOWN')
        elseif string.find(getProperty('singAnimations['..i..']'), "UP") or string.find(getProperty('singAnimations['..i..']'), "ODD") then
            table.insert(types, 'sing_dodgeUP')
        elseif string.find(getProperty('singAnimations['..i..']'), "RIGHT") then
            table.insert(types, 'sing_dodgeRIGHT')
        end
    end
end

function noteMiss(i, d, t, s)
    if t == 'GunshotNote' then
        addHealth('-0.25')
    end
end

function goodNoteHit(i, d, t, s)
    if t == 'GunshotNote' then
        triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"sing_dodgeLEFT"}) and types[d + 1] or 'dodge', 'BF')

        triggerEvent('Play Animation', callMethod("dad.animation.exists", {"singSHOOT"}) and 'singSHOOT' or 'shoot', 'Dad')
    end
end

poop = 1

function opponentNoteHit(i, d, t, s)
    if t == 'GunshotNote' then
        triggerEvent('Add Camera Zoom', 0.0625 / 4, 0)
        cancelTween('camGame')
        setProperty('camGame.angle', poop * 4)
        poop = poop * - 1
        doTweenAngle('camGame', 'camGame', 0, 2 * (stepCrochet / 1000), 'quartOut')
    end
end