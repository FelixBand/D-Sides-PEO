function onCreate()
    makeLuaSprite('sky', 'backgrounds/tricky/tric_sky', -400, -120)
    addLuaSprite('sky', false)
    setScrollFactor('sky', 0.4, 0.58)
    scaleObject('sky', 1.5, 1.5, false)

    createInstance('critica', 'flixel.addons.display.FlxBackdrop', {nil, 0x11, 0, 0})
    loadFrames("critica", "backgrounds/tricky/signs")
    addInstance('critica', false)
    addAnimationByPrefix("critica", "1", "improb", 24, true)
    addAnimationByPrefix("critica", "2", "incorrect", 24, true)
    addAnimationByPrefix("critica", "3", "invalid", 24, true)
    addAnimationByPrefix("critica", "4", "correction", 24, true)
    setProperty('critica.velocity.x', 800)
    setProperty('critica.alpha', 0.001)

    createInstance('fog1', 'flixel.addons.display.FlxBackdrop', {nil, 0x01, 0, 0})
    loadGraphic('fog1', 'backgrounds/tricky/tricky_fog')
    setProperty('fog1.y', -400)
    setScrollFactor('fog1', 0.53, 0.2)
    setBlendMode('fog1', 'ADD')
    addInstance('fog1', false)
    scaleObject('fog1', 1.2, 1.2, false)
    setProperty('fog1.alpha', 0.2)

    makeLuaSprite('rusa', 'backgrounds/tricky/tric_smasher', 600, -620 + 750)
    addLuaSprite('rusa', false)
    scaleObject('rusa', 1.5, 1.5, false)
    setScrollFactor('rusa', 0.6, 0.82)

    makeLuaSprite('palo', 'backgrounds/tricky/tric_stick', 400, -620 + 350)
    addLuaSprite('palo', false)
    scaleObject('palo', 1.5, 1.5, false)
    setScrollFactor('palo', 0.7, 0.86)

    makeLuaSprite('ferris', 'backgrounds/tricky/tric_ferris', 2000, -670)
    addLuaSprite('ferris', false)
    scaleObject('ferris', 1.5, 1.5, false)
    setScrollFactor('ferris', 0.87, 0.96)

    makeLuaSprite('floor', 'backgrounds/tricky/tric_floor', -300, -620)
    addLuaSprite('floor', false)
    scaleObject('floor', 1.5, 1.5, false)

    makeLuaSprite('cor1', 'backgrounds/tricky/Body1', -430, -620 + 1200)
    addLuaSprite('cor1', false)
    scaleObject('cor1', 1.3, 1.3, false)

    makeLuaSprite('cor2', 'backgrounds/tricky/Body2', 1800, -620 + 710)
    addLuaSprite('cor2', false)

    makeLuaSprite('hotdog', 'backgrounds/tricky/tric_hotdog', 2300, -620 + 1700)
    addLuaSprite('hotdog', false)
    scaleObject('hotdog', 1.5, 1.5, false)
    setScrollFactor('hotdog', 1.1, 1)

    makeLuaSprite('fog2', 'backgrounds/tricky/tric_fog', -300, -620)
    addLuaSprite('fog2', false)
    scaleObject('fog2', 1.5, 1.5, false)
    setScrollFactor('fog2', 1.1, 1)

    makeLuaSprite('dark', nil, getProperty('floor.x') - 400, getProperty('floor.y') - 400)
    makeGraphic('dark', getProperty('floor.width') + 700, getProperty('floor.height') + 800, 'd4ff00')
    addLuaSprite('dark', true)
    setBlendMode('dark', 'SUBTRACT')
    setProperty('dark.alpha', 0.07)
end

poop = 0.01

function onUpdate(elapsed)
    setProperty('dark.alpha', getProperty('dark.alpha') + (poop * elapsed))
    if getProperty('dark.alpha') >= 0.175 then
        poop = -0.01
    elseif getProperty('dark.alpha') <= 0.05 then
        poop = 0.01
    end
end