function onCreatePost()
    setTimeBarColors('ea97c3', '000000')
end

function onBeatHit()
    if curBeat == 240 then
        setProperty('camHUD.alpha', 0)
        setProperty('gf.alpha', 0)
    end
end