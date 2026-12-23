function onEvent(name,v1,v2)
    if name == 'Set Cam Zoom' then
        setProperty('defaultCamZoom', v1 * (getPropertyFromClass("states.PlayState", "isPixelStage") and 0.25 or 1))
    end
end