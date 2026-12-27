function onCreate()
    makeLuaSprite('bg', 'backgrounds/ourple/feddy', -671, -170)
    addLuaSprite('bg', false)
    setScrollFactor('bg', 1, 1)
    scaleObject('bg', 0.675, 0.675)
    screenCenter('bg')
    setProperty('bg.y', getProperty('bg.y') + 50)
end