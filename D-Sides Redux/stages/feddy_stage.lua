function onCreate()
    makeAnimatedLuaSprite('bg', 'backgrounds/ourple/perf', 0, 0)
    addAnimationByPrefix('bg', 'idle', 'performancewall', 24, false)
    setScrollFactor('bg', 1, 1)
    addLuaSprite('bg', false)
    scaleObject('bg', 3 * 0.85, 3 * 0.85)
    setProperty('bg.antialiasing', false)

    for i = 0, 5 do
        makeAnimatedLuaSprite('kid'..i, 'backgrounds/ourple/perf', -1000 + (700 * i), -400)
        addAnimationByPrefix('kid'..i, 'idle', 'Kid Idle', getRandomInt(11, 18), true)
        addLuaSprite('kid'..i, false)
        scaleObject('kid'..i, 3 * 0.85, 3 * 0.85)
        setProperty('kid'..i..'.antialiasing', false)
    end

    makeAnimatedLuaSprite('gr', 'backgrounds/ourple/perf', 0, 0)
    addAnimationByPrefix('gr', 'idle', 'performanceground', 24, false)
    setScrollFactor('gr', 1, 1)
    addLuaSprite('gr', false)
    scaleObject('gr', 3 * 0.85, 3 * 0.85)
    setProperty('gr.antialiasing', false)

    makeAnimatedLuaSprite('mon', 'backgrounds/ourple/perf', 600, 850)
    addAnimationByPrefix('mon', 'fall', 'Bag Drop', 24, false)
    setScrollFactor('mon', 1, 1)
    addLuaSprite('mon', false)
    scaleObject('mon', 3 * 0.85, 3 * 0.85)
    setProperty('mon.antialiasing', false)
    setProperty('mon.alpha', 0.001)
end

function onEvent(n,v1,v2)
    if n == 'Song Events' and v1 == 'money' then
        triggerEvent('Play Animation', 'shock', 'BF')

        runTimer('shock', 0.25)

        playAnim('mon', 'fall')
        setProperty('mon.alpha', 1)
    end

    if n == 'Camera Follow Pos' and v1 ~= '' and v2 ~= '' then
        setProperty('camFollow.x', getMidpointX('gf') + (getProperty('gf.cameraPosition[0]') + (getProperty('girlfriendCameraOffset[0]'))))
        setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))
    end
end

function onTimerCompleted(tag)
    if tag == 'shock' then
        triggerEvent('Play Animation', 'shake', 'BF')
    end
end

function onSongStart()
    for i = 0, (getPropertyFromClass('objects.Note','maniaKeys') * 2) - 1 do
		if middlescroll then
		-- nothing
		else
            side = i > getPropertyFromClass('objects.Note','maniaKeys') - 1 and 'Opponent' or 'Player'
            noteTweenX('jaja'..i, i, _G['default'..side..'StrumX'..(i % getPropertyFromClass('objects.Note','maniaKeys'))], 0.5, 'quadOut')
		end
	end
end

function onCreatePost()
    if getProperty('boyfriend.Custom') then
        characterFlip('boyfriend')
    end

    if getProperty('dad.Custom') then
        characterFlip('dad')
    end
end