meta = callMethodFromClass('tjson.TJSON', 'parse', {getTextFromFile('data/'..songPath..'/metadata.json')})
composers = stringSplit(meta.composer, ',')

function onCreate()
    makeLuaSprite('block', nil, -500, 200)
    makeGraphic('block', 365, 130, '000000')
    addLuaSprite('block', false)
    setObjectCamera('block', 'camOther')
    setProperty('block.alpha', 0.7)

    makeLuaText('songName', songName, screenWidth, -480, 220)
    addLuaText('songName')
    setObjectCamera('songName', 'camOther')
    setTextSize('songName', 32)
    setTextFont('songName', 'rge.ttf')
    setTextAlignment('songName', 'left')

    makeLuaSprite('disc', 'UI/game/CD', -460, 182)
    addLuaSprite('disc', false)
    setObjectCamera('disc', 'camOther')
    scaleObject('disc', 0.3, 0.3)
    setProperty('disc.angularVelocity', 250)

    makeLuaText('credits', 'BY: ', screenWidth, -480, 220 + getProperty('songName.height'))
    addLuaText('credits')
    setObjectCamera('credits', 'camOther')
    setTextSize('credits', 20)
    setTextFont('credits', 'rge.ttf')
    setTextAlignment('credits', 'left')
    setTextBorder('credits', 1, '000000', 'OUTLINE')

    for i = 1, #composers do
        setTextString('credits', getTextString('credits')..composers[i]..'\n')
    end

    if songName == 'Dad Battle' then
        time = 128
    elseif songName == 'Spookeez' or songName == 'Try Harder' or songName == 'Milk' then
        time = 64
    elseif songName == 'Ghastly' then
        time = 32
    elseif songName == 'Monster' then
        time = 1087
    elseif songName == 'Endless' then
        time = 16
    elseif songName == 'Execution' then
        time = 1696
    elseif songName == 'Too Slow' then
        time = 592
    elseif songName == 'Manifest' then
        time = 384
    elseif songName == 'No Take Backs' then
        time = 257
    elseif songName == 'Lockjaw' or songName == 'Titular' then
        time = 144
    elseif songName == 'Legacy' then
        time = 288
    else
        time = 1
    end
end

function onStepHit()
    if curStep == time then
        doTweenX('block', 'block', 0, 1.2, 'quartOut')
        doTweenX('songName', 'songName', 20, 1.2, 'quartOut')
        doTweenX('disc', 'disc', 325, 1.2, 'quartOut')
        doTweenX('credits', 'credits', 20, 1.2, 'quartOut')

        runTimer('leave', 3)
    end
end

function onTimerCompleted(tag)
    if tag == 'leave' then
        doTweenX('block', 'block', -500, 1.2, 'quartOut')
        doTweenX('songName', 'songName', -480, 1.2, 'quartOut')
        doTweenX('disc', 'disc', -460, 1.2, 'quartOut')
        doTweenX('credits', 'credits', -480, 1.2, 'quartOut')
    end
end