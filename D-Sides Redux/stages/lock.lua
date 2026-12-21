function onCreate()
    makeLuaSprite('sky', 'backgrounds/lock/sky', 0, 0)
    addLuaSprite('sky', false)
    setScrollFactor('sky', 0.3, 0.3)
    scaleObject('sky', 1.5, 1.5)
    screenCenter('sky')

    makeLuaSprite('ci3', 'backgrounds/lock/city3', 0, 0)
    addLuaSprite('ci3', false)
    setScrollFactor('ci3', 0.4, 0.4)
    scaleObject('ci3', 1.5, 1.5)
    screenCenter('ci3')
    setProperty('ci3.y', getProperty('ci3.y') - 100)

    makeLuaSprite('ci2', 'backgrounds/lock/city2', 0, 0)
    addLuaSprite('ci2', false)
    setScrollFactor('ci2', 0.5, 0.5)
    scaleObject('ci2', 1.5, 1.5)
    screenCenter('ci2')

    makeLuaSprite('ci', 'backgrounds/lock/city', 0, 0)
    addLuaSprite('ci', false)
    setScrollFactor('ci', 0.55, 0.55)
    scaleObject('ci', 1.5, 1.5)
    screenCenter('ci')

    makeLuaSprite('build', 'backgrounds/lock/build', -700, -300)
    addLuaSprite('build', false)
    setScrollFactor('build', 0.6, 0.6)
    scaleObject('build', 1.5, 1.5)

    makeAnimatedLuaSprite('smo1', 'backgrounds/lock/LockjawSmoke', 420, -660)
    addAnimationByPrefix('smo1', 'idle', 'smoke1', 24, true)
    addLuaSprite('smo1', false)

    makeAnimatedLuaSprite('smo2', 'backgrounds/lock/LockjawSmoke', -1100, -750)
    addAnimationByPrefix('smo2', 'idle', 'smoke2', 24, true)
    addLuaSprite('smo2', false)

    makeLuaSprite('floor', 'backgrounds/lock/floor', 0, 0)
    addLuaSprite('floor', false)
    scaleObject('floor', 1.5, 1.5)
    screenCenter('floor')
    setProperty('floor.x', getProperty('floor.x') - 75)
    setProperty('floor.y', getProperty('floor.y') + 150)

    makeAnimatedLuaSprite('gr1', 'backgrounds/lock/LockjawGrunts', 0, 330)
    addAnimationByPrefix('gr1', 'idle', 'bgGrunt', 24, true)
    addLuaSprite('gr1', false)
    scaleObject('gr1', 1.5, 1.5)

    makeAnimatedLuaSprite('gr2', 'backgrounds/lock/LockjawGrunts', 1400, 280)
    addAnimationByPrefix('gr2', 'idle', 'corndog', 24, true)
    addLuaSprite('gr2', false)
    scaleObject('gr2', 1.5, 1.5)

    makeAnimatedLuaSprite('gr3', 'backgrounds/lock/LockjawGrunts', 750, 1200)
    addAnimationByPrefix('gr3', 'idle', 'fgGrunt', 24, true)
    addLuaSprite('gr3', true)
    scaleObject('gr3', 1.5, 1.5)

    makeLuaSprite('red', nil, -900, 0)
    makeGraphic('red', 3000, 600, 'RED')
    addLuaSprite('red')
    setScrollFactor('red', 0, 0)
    setBlendMode('red', 'ADD')
    setProperty('red.alpha', 0.001)
end

function onStepHit()
    if curStep == 140 then
        setProperty('sky.alpha', 0.001)
        setProperty('ci3.alpha', 0.001)
        setProperty('ci2.alpha', 0.001)
        setProperty('ci.alpha', 0.001)
        setProperty('build.alpha', 0.001)
        setProperty('smo1.alpha', 0.001)
        setProperty('smo2.alpha', 0.001)
        setProperty('floor.alpha', 0.001)
        setProperty('gr1.alpha', 0.001)
        setProperty('gr2.alpha', 0.001)
        setProperty('gr3.alpha', 0.001)
    end

    if curStep == 144 then
        setProperty('sky.alpha', 1)
        setProperty('ci3.alpha', 1)
        setProperty('ci2.alpha', 1)
        setProperty('ci.alpha', 1)
        setProperty('build.alpha', 1)
        setProperty('smo1.alpha', 1)
        setProperty('smo2.alpha', 1)
        setProperty('floor.alpha', 1)
        setProperty('gr1.alpha', 1)
        setProperty('gr2.alpha', 1)
        setProperty('gr3.alpha', 1)
    end
end

what = 1

function goodNoteHit(i,d,t,s)
    if t == 'AxeNote' then
        what = what * - 1
        setProperty('red.alpha', 1)
        setProperty('red.angle', what * 5)
        setProperty('red.scale.y', 1)

        doTweenAlpha('redA', 'red', 0.001, 0.6, 'circOut')
        doTweenAngle('redAN', 'red', 0, 0.6, 'circOut')
        doTweenY('redY', 'red', 0.001, 0.7, 'circOut')
    end
end