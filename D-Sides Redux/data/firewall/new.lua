function goodNoteHit(i,d,t,s)
    if not s and not leftSide then
        ratingIndex = getProperty('comboGroup.length') - (getProperty('showCombo') and 2 or 1)
                
        if getProperty('showComboNum') then
            ratingIndex = ratingIndex - (combo >= 1000 and 4 or 3)
        end

        scaleObject('comboGroup.members[' .. ratingIndex .. ']', 1, 1)

        if getProperty('showComboNum') then
            local numIndex = getProperty('combo') >= 1000 and 4 or 3
            for v = 1, numIndex  do
                local i = (ratingIndex + numIndex - v + (getProperty('showCombo') and 2 or 1))

                scaleObject('comboGroup.members[' .. i .. ']', 2, 2)
            end
        end
    end
end

function opponentNoteHit(i,d,t,s)
    if not s and leftSide then
        ratingIndex = getProperty('comboGroup.length') - (getProperty('showCombo') and 2 or 1)
                
        if getProperty('showComboNum') then
            ratingIndex = ratingIndex - (combo >= 1000 and 4 or 3)
        end

        scaleObject('comboGroup.members[' .. ratingIndex .. ']', 1, 1)

        if getProperty('showComboNum') then
            local numIndex = getProperty('combo') >= 1000 and 4 or 3
            for v = 1, numIndex  do
                local i = (ratingIndex + numIndex - v + (getProperty('showCombo') and 2 or 1))

                scaleObject('comboGroup.members[' .. i .. ']', 2, 2)
            end
        end
    end
end

function onEvent(n,v1,v2)
    if n == 'Camera Follow Pos' then
        if v1 ~= '' and v2 ~= '' then
            setProperty('camFollow.x', getMidpointX('gf') + getProperty('gf.cameraPosition[0]') + getProperty('girlfriendCameraOffset[0]'))
            setProperty('camFollow.y', getMidpointY('gf')+getProperty('gf.cameraPosition[1]')+getProperty('girlfriendCameraOffset[1]'))
        end
    end
end

function onCreatePost()
    setTimeBarColors('fb7f43', '000000')

    if shadersEnabled then
        makeLuaSprite("sonic")
        setSpriteShader('sonic','sonic_trans')

        runHaxeCode([[
            game.camGame.setFilters([new ShaderFilter(game.getLuaObject("sonic").shader)]);
        ]])

        setShaderFloat('sonic', 'percent', 1)
    end

    setProperty('camGame.zoom', 2)
    setProperty('camGame.angle', 22)

    setProperty('introSoundsSuffix', '')

    setTextFont('scoreTxt', 'PressStart2P.ttf')

    if isRoomConnected() then
        setTextFont('scoreTxtP1', 'PressStart2P.ttf')
        setTextFont('scoreTxtP2', 'PressStart2P.ttf')
    end

    setTextFont('botplayTxt', 'PressStart2P.ttf')
    screenCenter('botplayTxt', 'x')

    setTextFont('timeTxt', 'vcr.ttf')

    loadGraphic('healthBar.bg', 'health')
    scaleObject('healthBar.bg', 2.75, 2.75)
    setProperty('healthBar.bg.antialiasing', false)
    setProperty('healthBar.bg.offset.x', -190)
    setProperty('healthBar.bg.offset.y', -13)
end

function onSongStart()
    doTweenZoom('camGameZ', 'camGame', 0.5, 1.2, 'quadOut')
    doTweenAngle('camGameAN', 'camGame', 0, 1.2, 'quadOut')

    if shadersEnabled then
        runHaxeCode([[
            FlxTween.num(1, 0, 0.4, {ease: FlxEase.linear}, function(num:Float) {
                game.getLuaObject("sonic").shader.setFloat('percent', num);
            });
        ]])
    end
end

function onCountdownTick(t)
	if t == 1 then
        scaleObject('countdownReady', 1, 1)
	elseif t == 2 then
        scaleObject('countdownSet', 1, 1)
	elseif t == 3 then
        scaleObject('countdownGo', 1, 1)
	end
end

function onStepHit()
    if curStep == 56 then
        setProperty('defaultCamZoom', 0.65)
    end

    if curStep == 1614 then
        triggerEvent('Play Animation', 'glitch', 'Dad')
    end
end