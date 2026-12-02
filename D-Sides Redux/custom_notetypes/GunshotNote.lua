function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GunshotNote' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'UI/game/notes/bullet/bull')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end
end

function noteMiss(i, d, t, s)
    if t == 'GunshotNote' then
        addHealth('-0.25')
    end
end

types = {'sing_dodgeLEFT', 'sing_dodgeDOWN', 'sing_dodgeUP', 'sing_dodgeRIGHT'}

function goodNoteHit(i, d, t, s)
    if t == 'GunshotNote' then
        triggerEvent('Play Animation', types[d + 1], 'BF')
        triggerEvent('Play Animation', 'singSHOOT', 'Dad')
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