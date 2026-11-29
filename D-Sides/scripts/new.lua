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

        var epic:Rating = new Rating("epic");
        epic.hitWindow = 22.5;
        epic.score = 500;
        game.ratingsData.insert(0, epic);
    ]])
end