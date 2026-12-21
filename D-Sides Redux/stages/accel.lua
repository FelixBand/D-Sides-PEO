function onCreate()
    makeLuaSprite('bg', 'backgrounds/accel/bg', -1050, -400)
    addLuaSprite('bg', false)
    scaleObject('bg', 1.125, 1.125, false)
    setScrollFactor('bg', 0.7, 0.6)

    makeAnimatedLuaSprite('speak', 'backgrounds/accel/djset', -320, -195)
    addAnimationByPrefix('speak', 'idle', 'DJ Set', 24, false)
    scaleObject('speak', 0.7, 0.7, false)
    setScrollFactor('speak', 0.7, 0.6)
    addLuaSprite('speak', false)

    makeAnimatedLuaSprite('screen1', 'backgrounds/accel/AccelerantScreens', -955, -275)
    addAnimationByPrefix('screen1', 'static', 'ScreensLeftStatic', 24, true)
    addAnimationByPrefix('screen1', 'tricky', 'ScreensLeftTricky', 24, true)
    addAnimationByPrefix('screen1', 'idle', 'ScreensLeftHank', 24, true)
    setScrollFactor('screen1', 0.7, 0.6)
    scaleObject('screen1', 1.125, 1.125, false)
    addLuaSprite('screen1', false)

    makeAnimatedLuaSprite('screen2', 'backgrounds/accel/AccelerantScreens', 1090, -360)
    addAnimationByPrefix('screen2', 'static', 'ScreensRightStatic', 24, true)
    addOffset('screen2', 'static', -40, -52)
    addAnimationByPrefix('screen2', 'tricky', 'ScreensRightTricky', 24, true)
    addOffset('screen2', 'tricky', 32, -5)
    addAnimationByPrefix('screen2', 'idle', 'ScreensRightHank', 24, true)
    addOffset('screen2', 'idle', -40, -60)
    setScrollFactor('screen2', 0.7, 0.6)
    scaleObject('screen2', 1.125, 1.125)
    addLuaSprite('screen2', false)

    createInstance('sanford', 'objects.Character', {-360, 100, 'grunt_bonus', false})
	addInstance('sanford', false)
    setScrollFactor('sanford', 0.7, 0.6)
    playAnim('sanford', 'idle-sanford', true)
    setProperty('sanford.alpha', 0.001)
    setProperty('sanford.skipDance', true)

    createInstance('gf2', 'objects.Character', {910, 120, 'grunt_bonus', false})
	addInstance('gf2', false)
    setScrollFactor('gf2', 0.7, 0.6)
    playAnim('gf2', 'danceLeft-gf', true)
    setProperty('gf2.alpha', 0.001)

    makeLuaSprite('l5', 'backgrounds/accel/l5', -312, 145)
    addLuaSprite('l5', false)
    scaleObject('l5', 1.125, 1.125, false)
    setScrollFactor('l5', 0.7, 0.6)
    setProperty('l5.blend', 0)
    setProperty('l5.alpha', 0.001)

    makeLuaSprite('l7', 'backgrounds/accel/l7', -312, 145)
    addLuaSprite('l7', false)
    scaleObject('l7', 1.125, 1.125, false)
    setScrollFactor('l7', 0.7, 0.6)
    setProperty('l7.blend', 0)
    setProperty('l7.alpha', 0.001)

    makeLuaSprite('l6', 'backgrounds/accel/l6', 994, 260)
    addLuaSprite('l6', false)
    scaleObject('l6', 1.125, 1.125, false)
    setScrollFactor('l6', 0.7, 0.6)
    setProperty('l6.blend', 0)
    setProperty('l6.alpha', 0.001)

    makeLuaSprite('l8', 'backgrounds/accel/l8', 680, 260)
    addLuaSprite('l8', false)
    scaleObject('l8', 1.125, 1.125, false)
    setScrollFactor('l8', 0.7, 0.6)
    setProperty('l8.blend', 0)
    setProperty('l8.alpha', 0.001)

    makeLuaSprite('redTricky', 'backgrounds/accel/stageGradient', -1000, 340)
    addLuaSprite('redTricky', false)
    setProperty('redTricky.color', 0xFF0000)
    scaleObject('redTricky', 2.25, 1.025, false)
    setBlendMode('redTricky', 'ADD')
    setProperty('redTricky.alpha', 0.001)

    makeLuaSprite('lightTricky1', 'backgrounds/accel/Light', -400, -240)
    addLuaSprite('lightTricky1', false)
    setProperty('lightTricky1.color', 0xFF0000)
    scaleObject('lightTricky1', 1.5, 1.5, false)
    setBlendMode('lightTricky1', 'ADD')
    setProperty('lightTricky1.alpha', 0.001)

    makeLuaSprite('lightTricky2', 'backgrounds/accel/Light', 1200, -240)
    addLuaSprite('lightTricky2', false)
    setProperty('lightTricky2.color', 0xFF0000)
    scaleObject('lightTricky2', 1.5, 1.5, false)
    setBlendMode('lightTricky2', 'ADD')
    setProperty('lightTricky2.alpha', 0.001)

    makeLuaSprite('l1', 'backgrounds/accel/l1', -830, 420)
    addLuaSprite('l1', false)
    scaleObject('l1', 1.125, 1.125, false)
    setScrollFactor('l1', 0.7, 0.6)
    setBlendMode('l1', 'ADD')
    setProperty('l1.alpha', 0.001)

    makeLuaSprite('l3', 'backgrounds/accel/l3', -830, 420)
    addLuaSprite('l3', false)
    scaleObject('l3', 1.125, 1.125, false)
    setScrollFactor('l3', 0.7, 0.6)
    setBlendMode('l3', 'ADD')
    setProperty('l3.alpha', 0.001)

    makeLuaSprite('l2', 'backgrounds/accel/l2', 1080, 500)
    addLuaSprite('l2', false)
    scaleObject('l2', 1.125, 1.125, false)
    setScrollFactor('l2', 0.7, 0.6)
    setBlendMode('l2', 'ADD')
    setProperty('l2.alpha', 0.001)

    makeLuaSprite('l4', 'backgrounds/accel/l4', 1460, 500)
    addLuaSprite('l4', false)
    scaleObject('l4', 1.125, 1.125, false)
    setScrollFactor('l4', 0.7, 0.6)
    setBlendMode('l4', 'ADD')
    setProperty('l4.alpha', 0.001)

    makeLuaSprite('floor', 'backgrounds/accel/stage', -850, 425)
    addLuaSprite('floor', false)
    scaleObject('floor', 1.125, 1.125, false)

    createInstance('fgGrunt1', 'objects.Character', {-950, 600, 'grunt_fg', false})
	addInstance('fgGrunt1', true)
    setScrollFactor('fgGrunt1', 1.2, 1.1)
    playAnim('fgGrunt1', 'enter-left', true)
    setProperty('fgGrunt1.alpha', 0.001)

    createInstance('fgGrunt2', 'objects.Character', {1550, 600, 'grunt_fg', false})
	addInstance('fgGrunt2', true)
    setScrollFactor('fgGrunt2', 1.2, 1.1)
    playAnim('fgGrunt2', 'enter-right', true)
    setProperty('fgGrunt2.flipX', true)
    setProperty('fgGrunt2.alpha', 0.001)

    makeAnimatedLuaSprite('jeebus', 'backgrounds/accel/cameos', -100, -1050)
    addAnimationByPrefix('jeebus', 'braaap', 'JebusFullEntrance', 24, false)
    addLuaSprite('jeebus', false)
    setProperty('jeebus.alpha', 0.001)

    makeAnimatedLuaSprite('agent1', 'backgrounds/accel/cameos', 1450, -900)
    addAnimationByPrefix('agent1', 'braaap', 'Agent1Cameo', 24, false)
    addLuaSprite('agent1', false)
    setScrollFactor('agent1', 0.7, 0.6)
    setProperty('agent1.alpha', 0.001)

    makeAnimatedLuaSprite('scrap', 'backgrounds/accel/cameos', -1100, -1150)
    addAnimationByPrefix('scrap', 'braaap', 'ScrapefaceCameo', 24, false)
    addLuaSprite('scrap', false)
    setScrollFactor('scrap', 0.7, 0.6)
    setProperty('scrap.alpha', 0.001)
end

function onCreatePost()
    setScrollFactor('gfGroup', 0.7, 0.6)

    setObjectOrder('gfGroup', getObjectOrder('speak'))

    createInstance('girl', 'objects.Character', {(getMidpointX('gf') - getProperty('gf.width') / 2) - 150, getMidpointY('gf') - getProperty('gf.height') / 2, 'grunt_gf_accel', false})
	addInstance('girl', false)
    setScrollFactor('girl', 0.7, 0.6)
    playAnim('girl', 'dieTRICK-2', true)
    setProperty('girl.alpha', 0.001)
    setProperty('girl.skipDance', true)
end

function onBeatHit()
    playAnim('speak', 'idle', true)
end

function onUpdatePost()
    if getProperty('girl.animation.finished') then
        setProperty('girl.alpha', 0.001)
    end

    if getProperty('fgGrunt1.animation.finished') and getProperty('fgGrunt1.animation.curAnim.name') == 'die-left' then
        setProperty('fgGrunt1.alpha', 0.001)
    end

    if getProperty('fgGrunt2.animation.finished') and getProperty('fgGrunt2.animation.curAnim.name') == 'die-right' then
        setProperty('fgGrunt2.alpha', 0.001)
    end
end

function onEvent(name,v1,v2)
    if name == 'Song Events' and v1 == 'tricky die' then
        setObjectOrder('girl', getObjectOrder('speak') + 1)
    end
end