function onCreatePost()
    setTimeBarColors('ff0101', '000000')
end

function onUpdatePost()
    if curStep < 16 or curStep >= 528 and curStep <= 688 or curStep >= 714 and curStep <= 720 or curStep >= 816 and curStep <= 848 or curStep >= 880 and curStep <= 944 or curStep >= 1584 then
        setProperty('camFollow.x', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))))
        setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))
    else
        setProperty('camFollow.x', mustHitSection and getMidpointX('boyfriend')-getProperty('boyfriend.cameraPosition[0]')+getProperty('boyfriendCameraOffset[0]')-100 or getMidpointX('dad')+getProperty('dad.cameraPosition[0]')+getProperty('opponentCameraOffset[0]')+150)
        setProperty('camFollow.y', mustHitSection and getMidpointY('boyfriend')+getProperty('boyfriend.cameraPosition[1]')+getProperty('boyfriendCameraOffset[1]')-100 or getMidpointY('dad')+getProperty('dad.cameraPosition[1]')+getProperty('opponentCameraOffset[1]')-100)
    end
end