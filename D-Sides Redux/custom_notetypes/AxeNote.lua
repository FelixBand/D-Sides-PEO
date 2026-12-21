function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'AxeNote' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'UI/game/notes/axe/axe')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
            setProperty('unspawnNotes['..i..'].rgbShader.enabled', false)
        end
    end
end

function goodNoteHit(i,d,t,s)
    if t == 'AxeNote' then
        if getProperty('dad.idleSuffix') == '-alt' then
            triggerEvent('Play Animation', 'swing2', 'Dad')
        else
            triggerEvent('Play Animation', 'swing', 'Dad')
        end
    end
end