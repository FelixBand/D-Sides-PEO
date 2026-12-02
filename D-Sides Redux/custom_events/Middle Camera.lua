function onEvent(n,v1,v2)
    if n == 'Middle Camera' then
        if v1 == 'on' then 
            setProperty('camFollow.x', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))))
            setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))

            setProperty('defaultCamZoom', callMethodFromClass('backend.StageData','getStageFile',{curStage}).defaultZoom)

            setProperty('isCameraOnForcedPos', true)
        else
            setProperty('isCameraOnForcedPos', false)

            setProperty('camFollow.x', mustHitSection and getMidpointX('boyfriend') - 100 - (getProperty('boyfriend.cameraPosition[0]') - (getProperty('boyfriendCameraOffset[0]'))) or getMidpointX('dad') + 150 + (getProperty('dad.cameraPosition[0]') + (getProperty('opponentCameraOffset[0]'))))
            setProperty('camFollow.y', mustHitSection and getMidpointY('boyfriend') - 100 + (getProperty('boyfriend.cameraPosition[1]') + (getProperty('boyfriendCameraOffset[1]'))) or getMidpointY('dad') - 100 + (getProperty('dad.cameraPosition[1]') + (getProperty('opponentCameraOffset[1]'))))

            setProperty('defaultCamZoom', callMethodFromClass('backend.StageData','getStageFile',{curStage}).defaultZoom)
        end
    end
end