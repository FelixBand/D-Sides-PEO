valueOne = {}

function onEvent(n,v1,v2)
    if n == 'Lock On Camera' then
        if v1 ~= '' then 
            valueOne = stringSplit(v1, ',')
            
            setProperty('camFollow.x', valueOne[1])
            setProperty('camFollow.y', valueOne[2])
            callMethod("camGame.snapToTarget", {})

            setProperty('defaultCamZoom', v2 * (getPropertyFromClass("states.PlayState", "isPixelStage") and 0.25 or 1))
        else
            setProperty('camFollow.x', mustHitSection and getMidpointX('boyfriend') - 100 - (getProperty('boyfriend.cameraPosition[0]') - (getProperty('boyfriendCameraOffset[0]'))) or getMidpointX('dad') + 150 + (getProperty('dad.cameraPosition[0]') + (getProperty('opponentCameraOffset[0]'))))
            setProperty('camFollow.y', mustHitSection and getMidpointY('boyfriend') - 100 + (getProperty('boyfriend.cameraPosition[1]') + (getProperty('boyfriendCameraOffset[1]'))) or getMidpointY('dad') - 100 + (getProperty('dad.cameraPosition[1]') + (getProperty('opponentCameraOffset[1]'))))

            setProperty('defaultCamZoom', callMethodFromClass('backend.StageData','getStageFile',{curStage}).defaultZoom)
        end
    end
end