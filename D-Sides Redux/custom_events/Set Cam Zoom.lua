function onEvent(name,v1,v2)
    if name == 'Set Cam Zoom' then
        if songName == 'Lore' then
            setProperty('defaultCamZoom', v1 / 0.625)
        elseif songName == 'Performance' then
            setProperty('defaultCamZoom', v1 / 3)
        else
            setProperty('defaultCamZoom', v1 * (getPropertyFromClass("states.PlayState", "isPixelStage") and 0.25 or 1))
        end
    end
end