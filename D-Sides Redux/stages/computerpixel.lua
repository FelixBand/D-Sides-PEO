function onCreate()
    makeLuaSprite('bg', 'backgrounds/troubleshootin/subzero/bg', -1150, -440)
    addLuaSprite('bg', false)
    setScrollFactor('bg', 0.2, 0.2)
    scaleObject('bg', 4, 4)
    setProperty('bg.antialiasing', false)

    makeAnimatedLuaSprite('let', 'backgrounds/troubleshootin/subzero/torrent_hacked', 0, 0)
    addAnimationByPrefix('let', 'loading', 'Loading Bar', 24, true)
    addAnimationByPrefix('let', 'laugh', 'Laugh Pop Up', 24, true)
    addAnimationByPrefix('let', 'torrent', 'Torrent', 24, true)
    addAnimationByPrefix('let', 'bf', 'BF_GF', 24, true)
    addAnimationByPrefix('let', 'hacking', 'Hacking In', 24, true)
    addLuaSprite('let', false)
    setScrollFactor('let', 0.19, 0.19)
    setProperty('let.antialiasing', false)
    scaleObject('let', 4, 4)
    screenCenter('let')
    setProperty('let.x', getProperty('let.x') - 100)
    setProperty('let.y', getProperty('let.y') - 310)

    makeLuaSprite('pla', 'backgrounds/troubleshootin/subzero/bg-platforms', -1320, -570)
    addLuaSprite('pla', false)
    setScrollFactor('pla', 0.4, 0.4)
    scaleObject('pla', 4, 4)
    setProperty('pla.antialiasing', false)

    makeLuaSprite('gfPlatform', 'backgrounds/troubleshootin/subzero/platform-2', -150, 590)
    addLuaSprite('gfPlatform', false)
    setScrollFactor('gfPlatform', 0.75, 0.75)
    scaleObject('gfPlatform', 4, 4)
    setProperty('gfPlatform.antialiasing', false)

    makeLuaSprite('bfPlatform', 'backgrounds/troubleshootin/subzero/platform-1', 200, 695)
    addLuaSprite('bfPlatform', false)
    scaleObject('bfPlatform', 4, 4)
    setProperty('bfPlatform.antialiasing', false)
    setProperty('bfPlatform.flipX', true)

    makeLuaSprite('dadPlatform', 'backgrounds/troubleshootin/subzero/platform-1', -1000, 695)
    addLuaSprite('dadPlatform', false)
    scaleObject('dadPlatform', 4, 4)
    setProperty('dadPlatform.antialiasing', false)
end

function onCreatePost()
    setScrollFactor('gf', 0.75, 0.75)

    runHaxeCode([[
        FlxTween.tween(game.gfGroup, {y: game.gfGroup.y - 7}, 4, {ease: FlxEase.sineInOut, type: FlxTween.PINGPONG});
        FlxTween.tween(game.dadGroup, {y: game.dadGroup.y - 10}, 2, {ease: FlxEase.sineInOut, type: FlxTween.PINGPONG});
        FlxTween.tween(game.boyfriendGroup, {y: game.boyfriendGroup.y - 12}, 2.4, {ease: FlxEase.sineInOut, type: FlxTween.PINGPONG});
    ]])
end

function onUpdatePost()
    setProperty('gfPlatform.y', getProperty('gfGroup.y') + 260)
    setProperty('dadPlatform.y', getProperty('dadGroup.y') + 695)
    setProperty('bfPlatform.y', getProperty('boyfriendGroup.y') + 475)
end

function onStepHit()
    if curStep == 38 then
        playAnim('let', 'loading')
    end

    if curStep == 56 then
        playAnim('let', 'laugh')
        setProperty('defaultCamZoom', 0.65)
    end

    if curStep == 64 then
       automatedScreens = true
    end
end

automatedScreens = false;

function onSectionHit()
    if automatedScreens then
        playAnim('let', mustHitSection and 'bf' or 'torrent', true)
    end
end