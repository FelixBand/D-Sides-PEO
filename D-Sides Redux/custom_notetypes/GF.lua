function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GF' then
			setPropertyFromGroup('unspawnNotes',i,'ignoreNote',true)
			setPropertyFromGroup('unspawnNotes', i, 'multAlpha', 0)
			setProperty('unspawnNotes['..i..'].blockHit', true)
		end
	end
end

function onUpdate()
	for notes = 0,getProperty('notes.length')-1 do
		if getPropertyFromGroup('notes',notes,'noteType') == 'GF' then
			local noteDir = getPropertyFromGroup('notes',notes,'noteData')
			local noteDistance = getPropertyFromGroup('notes',notes,'distance')
			local noteType = getPropertyFromGroup('notes',notes,'noteType')
			local noteSus = getPropertyFromGroup('notes',notes,'isSustainNote')
			if not noteSus and noteDistance > -30 and noteDistance < 10 or noteSus and noteDistance > -30 and noteDistance < 20 then
				setProperty('gf.skipDance', true)
				cancelTimer('ick2')
				runTimer('ick2', 0.7, 1)

				local anim = getProperty('singAnimations['..noteDir..']')
				playAnim('gf',anim..'-alt',true)
			end
		end
	end
end

function onTimerCompleted(tag)
    if tag == 'ick2' then
        setProperty('gf.skipDance', false)
    end
end