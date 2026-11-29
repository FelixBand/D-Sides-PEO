function onCreatePost()
    setProperty('timeBar.visible', false)
    setProperty('timeTxt.visible', false)

    makeLuaSprite('yellow', '', 0, 0)
    makeGraphic('yellow', 1290, 730, 'b26e0d')
    addLuaSprite('yellow', false)
    setObjectCamera('yellow', 'camHUD')
    setProperty('yellow.alpha', 0.1)
    setBlendMode('yellow', 'SUBTRACT')
end