valueOne = {}
valueTwo = {}

function onEvent(n,v1,v2)
    if n == 'CamPosTween' then
        if not getPropertyFromClass("states.PlayState", "isPixelStage") then
            valueOne = stringSplit(v1, ',')
            valueTwo = stringSplit(v2, ',')

            setProperty('isCameraOnForcedPos', true)

            doTweenX('camFollowX', 'camFollow', valueOne[1], valueTwo[1], valueTwo[2])
            doTweenY('camFollowY', 'camFollow', valueOne[2], valueTwo[1], valueTwo[2])
        else
            setProperty('isCameraOnForcedPos', true)

            doTweenX('camFollowX', 'camFollow', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))), valueTwo[1], valueTwo[2])
            doTweenY('camFollowY', 'camFollow', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'), valueTwo[1], valueTwo[2])
        end
    end
end