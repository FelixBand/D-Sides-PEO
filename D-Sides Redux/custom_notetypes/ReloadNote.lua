function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'ReloadNote' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'UI/game/notes/bullet/bull')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end
end

function opponentNoteHit(i, d, t, s)
    if t == 'ReloadNote' then
        if callMethod("dad.animation.exists", {"singRELOAD"}) then
            triggerEvent('Play Animation', 'singRELOAD', 'Dad')
        else
            triggerEvent('Play Animation', 'reload', 'Dad')
        end
    end
end