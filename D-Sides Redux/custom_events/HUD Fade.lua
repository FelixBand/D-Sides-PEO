function onEvent(name,v1,v2)
    if name == 'HUD Fade' then
        doTweenAlpha('camHUD', 'camHUD', v1, v2)
    end
end