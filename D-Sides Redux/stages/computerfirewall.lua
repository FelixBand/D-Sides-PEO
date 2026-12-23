function onCreate()
    makeLuaSprite('bg', 'backgrounds/troubleshootin/firewall/bg', -1150, -440)
    addLuaSprite('bg', false)
    setScrollFactor('bg', 0.2, 0.2)
    scaleObject('bg', 4, 4)
    setProperty('bg.antialiasing', false)

    makeAnimatedLuaSprite('let', 'backgrounds/troubleshootin/firewall/caution', 0, 0)
    addAnimationByPrefix('let', 'hacking', 'caution', 24, true)
    addLuaSprite('let', false)
    setScrollFactor('let', 0.19, 0.19)
    setProperty('let.antialiasing', false)
    scaleObject('let', 4, 4)
    screenCenter('let')
    setProperty('let.x', getProperty('let.x') - 100)
    setProperty('let.y', getProperty('let.y') - 210)

    makeLuaSprite('pla', 'backgrounds/troubleshootin/firewall/bg-platforms', -1320, -570)
    addLuaSprite('pla', false)
    setScrollFactor('pla', 0.4, 0.4)
    scaleObject('pla', 4, 4)
    setProperty('pla.antialiasing', false)

    makeLuaSprite('gfPlatform', 'backgrounds/troubleshootin/firewall/platform-2', -150, 590)
    addLuaSprite('gfPlatform', false)
    setScrollFactor('gfPlatform', 0.75, 0.75)
    scaleObject('gfPlatform', 4, 4)
    setProperty('gfPlatform.antialiasing', false)

    makeLuaSprite('bfPlatform', 'backgrounds/troubleshootin/firewall/platform-1', 200, 695)
    addLuaSprite('bfPlatform', false)
    scaleObject('bfPlatform', 4, 4)
    setProperty('bfPlatform.antialiasing', false)
    setProperty('bfPlatform.flipX', true)

    makeLuaSprite('dadPlatform', 'backgrounds/troubleshootin/firewall/platform-1', -1000, 695)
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