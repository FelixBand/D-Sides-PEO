function onCreatePost()
    setTimeBarColors('a80134', '000000')
end

function onStepHit()
    if curStep == 636 then
        setProperty('camGame.alpha', 0)
        setProperty('camHUD.alpha', 0)
    end
end