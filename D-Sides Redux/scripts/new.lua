function onCreatePost()
    scaleObject('healthBar.leftBar', 0.98, 0.5, false)
    setProperty('healthBar.leftBar.offset.y', -1)
    scaleObject('healthBar.rightBar', 0.979, 0.5, false)
    setProperty('healthBar.rightBar.offset.y', -1)

    scaleObject('timeBar.leftBar', 0.98, 0.5, false)
    setProperty('timeBar.leftBar.offset.y', 5)
    scaleObject('timeBar.rightBar', 0.98, 0.5, false)
    setProperty('timeBar.rightBar.offset.y', 5)

    runHaxeCode([[
        import backend.Rating;

        var epic:Rating = new Rating(PlayState.isPixelStage ? 'epic' : 'pixelUI/epic-pixel');
        epic.hitWindow = 22.5;
        epic.score = 500;
        game.ratingsData.insert(0, epic);
    ]])
end

function onEvent(n,v1,v2)
    if n == 'Camera Follow Pos' and v1 == '' and v2 == '' then
        setProperty('camFollow.x', mustHitSection and getMidpointX('boyfriend') - 100 - (getProperty('boyfriend.cameraPosition[0]') - (getProperty('boyfriendCameraOffset[0]'))) or getMidpointX('dad') + 150 + (getProperty('dad.cameraPosition[0]') + (getProperty('opponentCameraOffset[0]'))))
        setProperty('camFollow.y', mustHitSection and getMidpointY('boyfriend') - 100 + (getProperty('boyfriend.cameraPosition[1]') + (getProperty('boyfriendCameraOffset[1]'))) or getMidpointY('dad') - 100 + (getProperty('dad.cameraPosition[1]') + (getProperty('opponentCameraOffset[1]'))))
    end
end