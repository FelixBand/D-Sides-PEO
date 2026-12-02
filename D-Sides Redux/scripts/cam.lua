anims = {}

function onCreatePost()
    for i = 0, getPropertyFromClass('objects.Note','maniaKeys') - 1 do
        if string.find(getProperty('singAnimations['..i..']'), "LEFT") then
            table.insert(anims, {-1, 0})
        elseif string.find(getProperty('singAnimations['..i..']'), "DOWN") then
            table.insert(anims, {0, 1})
        elseif string.find(getProperty('singAnimations['..i..']'), "UP") or string.find(getProperty('singAnimations['..i..']'), "ODD") then
            table.insert(anims, {0, -1})
        elseif string.find(getProperty('singAnimations['..i..']'), "RIGHT") then
            table.insert(anims, {1, 0})
        end
    end
end

function opponentNoteHit(id,d,t,s)
    if not mustHitSection and not getProperty('isCameraOnForcedPos') then
        setProperty('camGame.targetOffset.x', anims[d + 1][1] * 25)
        setProperty('camGame.targetOffset.y', anims[d + 1][2] * 25)

        runTimer('still', 1)
    end
end

function goodNoteHit(id,d,t,s)
    if mustHitSection and not getProperty('isCameraOnForcedPos') then
        setProperty('camGame.targetOffset.x', anims[d + 1][1] * 25)
        setProperty('camGame.targetOffset.y', anims[d + 1][2] * 25)

        runTimer('still', 1)
    end
end

function onTimerCompleted(tag)
    if tag == 'still' then
        setProperty('camGame.targetOffset.x', 0)
        setProperty('camGame.targetOffset.y', 0)
    end
end