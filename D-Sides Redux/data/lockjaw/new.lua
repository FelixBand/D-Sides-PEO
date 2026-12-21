function onCreatePost()
    setTimeBarColors('ff0101', '000000')

    if shadersEnabled then
        makeLuaSprite("hue")
        setSpriteShader('hue','hue')

        runHaxeCode([[
            game.camGame.setFilters([new ShaderFilter(game.getLuaObject("hue").shader)]);
        ]])
    end

    setProperty('camGame.zoom', 1.3)
    setProperty('gf.idleSuffix', '-intro')

    makeLuaSprite('black', nil, 0, 0)
    makeGraphic('black', 1290, 730, '000000')
    addLuaSprite('black', false)
    setObjectCamera('black', 'camOther')

    setProperty('camHUD.alpha', 0.001)
end

function onSongStart()
    triggerEvent('Play Animation', 'intro-loop', 'Dad')
    triggerEvent('Play Animation', 'intro', 'BF')

    runTimer('start1', 2)
    runTimer('start2', 12)

    setProperty('isCameraOnForcedPos', true)
    setProperty('camFollow.x', getMidpointX('boyfriend')-getProperty('boyfriend.cameraPosition[0]')+getProperty('boyfriendCameraOffset[0]')-100 + 240)
    setProperty('camFollow.y', getMidpointY('boyfriend')+getProperty('boyfriend.cameraPosition[1]')+getProperty('boyfriendCameraOffset[1]')-100)
    callMethod("camGame.snapToTarget", {})
end

function onTimerCompleted(tag)
    if tag == 'start1' then
        doTweenZoom('camGameZ', 'camGame', 0.975, 15, 'quadOut')
        doTweenX('camFollowX', 'camFollow', getMidpointX('boyfriend')-getProperty('boyfriend.cameraPosition[0]')+getProperty('boyfriendCameraOffset[0]')-100 + 120, 15, 'quintOut')
        doTweenY('camFollowY', 'camFollow', getMidpointY('boyfriend')+getProperty('boyfriend.cameraPosition[1]')+getProperty('boyfriendCameraOffset[1]')-100, 15, 'quintOut')
        doTweenAlpha('black', 'black', 0.001, 15)
    end

    if tag == 'start2' then
        doTweenZoom('camGameZ', 'camGame', 0.775, 8, 'quadOut')
        doTweenX('camFollowX', 'camFollow', getMidpointX('dad')+getProperty('dad.cameraPosition[0]')+getProperty('opponentCameraOffset[0]')+150 - 260, 7, 'quadInOut')
        doTweenY('camFollowY', 'camFollow', getMidpointY('dad')+getProperty('dad.cameraPosition[1]')+getProperty('opponentCameraOffset[1]')-100, 7, 'quadInOut')
    end

    if tag == 'blink' then
        doTweenAlpha('dadA', 'dad', 0.001, 0.275)
    end
end

function onStepHit()
    if curStep == 56 then
        triggerEvent('Play Animation', 'intro-thumb', 'GF')
    end

    if curStep == 140 then
        triggerEvent('Play Animation', 'intro-flash', 'Dad')
        doTweenZoom('camGameZ', 'camGame', 0.79, 0.1, 'circOut')
        runTimer('blink', 0.1)

        setProperty('boyfriend.alpha', 0.001)
        setProperty('gf.alpha', 0.001)
    end

    if curStep == 144 then
        setProperty('dad.alpha', 1)
        setProperty('gf.idleSuffix', '')
        characterDance('gf')
        cameraFlash('camOther', 'red', 1)

        setProperty('boyfriend.alpha', 1)
        setProperty('gf.alpha', 1)
        setProperty('camHUD.alpha', 1)
        setProperty('isCameraOnForcedPos', false)
    end

    if curStep == 465 then
        triggerEvent('Play Animation', 'trans', 'Dad')
        setProperty('dad.idleSuffix', '-alt')
    end

    if curStep == 2032 then
        doTweenAlpha('scoreTxt', 'scoreTxt', 0, 3)
    end

    if curStep == 2096 then
        doTweenAlpha('healthBar', 'healthBar', 0, 3)
        doTweenAlpha('iconP1', 'iconP1', 0, 3)
        doTweenAlpha('iconP2', 'iconP2', 0, 3)
    end

    if curStep == 2128 then
        triggerEvent('Play Animation', 'end', 'BF')
        triggerEvent('Play Animation', 'end', 'GF')
        triggerEvent('Play Animation', 'end', 'Dad')
        setProperty('boyfriend.skipDance', true)
        setProperty('gf.skipDance', true)
        setProperty('dad.skipDance', true)
    end

    if curStep == 2160 then
        doTweenAlpha('camHUD', 'camHUD', 0, 2)
    end

    if curStep == 2216 then
        cameraFlash('camOther', 'white', 1)
        setProperty('camGame.alpha', 0.001)
    end
end

player = 'bf'

function onEvent(n,v1,v2)
    if n == 'Song Events' then
        if v1 == 'swap' then
            if v2 == 'gf' then
                for i = 0, getProperty('unspawnNotes.length')-1 do
                    if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == '' or getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Duet' then
                            setPropertyFromGroup('unspawnNotes', i, 'noteType', 'GF Sing')
                        end
                    end
                end

                for i = 0, getProperty('notes.length')-1 do
                    if getPropertyFromGroup('notes', i, 'mustPress') then
                        if getPropertyFromGroup('notes', i, 'noteType') == '' or getPropertyFromGroup('notes', i, 'noteType') == 'Duet' then
                            setPropertyFromGroup('notes', i, 'noteType', 'GF Sing')
                        end
                    end
                end

                player = 'gf'

                runHaxeCode([[
                    iconP1.loadIcon(Paths.image('icons/icon-' + game.gf.healthIcon));
		            healthBar.rightBar.color = FlxColor.fromRGB(gf.healthColorArray[0], gf.healthColorArray[1], gf.healthColorArray[2]);
                ]])
            elseif v2 == 'duet' then
                for i = 0, getProperty('unspawnNotes.length')-1 do
                    if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == '' or getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GF Sing' then
                            setPropertyFromGroup('unspawnNotes', i, 'noteType', 'Duet')
                            setPropertyFromGroup('unspawnNotes', i, 'gfNote', false)
                        end
                    end
                end

                for i = 0, getProperty('notes.length')-1 do
                    if getPropertyFromGroup('notes', i, 'mustPress') then
                        if getPropertyFromGroup('notes', i, 'noteType') == '' or getPropertyFromGroup('notes', i, 'noteType') == 'GF Sing' then
                            setPropertyFromGroup('notes', i, 'noteType', 'Duet')
                            setPropertyFromGroup('notes', i, 'gfNote', false)
                        end
                    end
                end

                player = 'both'
            else
                for i = 0, getProperty('unspawnNotes.length')-1 do
                    if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Duet' or getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GF Sing' then
                            setPropertyFromGroup('unspawnNotes', i, 'noteType', '')
                            setPropertyFromGroup('unspawnNotes', i, 'gfNote', false)
                        end
                    end
                end

                for i = 0, getProperty('notes.length')-1 do
                    if getPropertyFromGroup('notes', i, 'mustPress') then
                        if getPropertyFromGroup('notes', i, 'noteType') == 'Duet' or getPropertyFromGroup('notes', i, 'noteType') == 'GF Sing' then
                            setPropertyFromGroup('notes', i, 'noteType', '')
                            setPropertyFromGroup('notes', i, 'gfNote', false)
                        end
                    end
                end

                player = 'bf'

                runHaxeCode([[
                    iconP1.loadIcon(game.boyfriend.custom ? Paths.image('../' + game.boyfriend.modDir + '/images/icons/icon-' + game.boyfriend.healthIcon) : Paths.image('icons/icon-' + game.boyfriend.healthIcon));
		            healthBar.rightBar.color = FlxColor.fromRGB(boyfriend.healthColorArray[0], boyfriend.healthColorArray[1], boyfriend.healthColorArray[2]);
                ]])
            end
        end
    end
end

function goodNoteHit(i,d,t,s)
    if t == 'Duet' then
        triggerEvent('Play Animation', getProperty('singAnimations['..d..']'), 'GF')
    end

    if t == 'AxeNote' then
        if player == 'bf' then
            triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"block"}) and 'block' or 'dodge', 'BF')
        elseif player == 'gf' then
            triggerEvent('Play Animation', callMethod("gf.animation.exists", {"block"}) and 'block' or 'dodge', 'GF')
        else
            triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"block"}) and 'block' or 'dodge', 'BF')
            triggerEvent('Play Animation', callMethod("gf.animation.exists", {"block"}) and 'block' or 'dodge', 'GF')
        end
    end
end

function noteMiss(i,d,t,s)
    if t == 'AxeNote' then
        if player == 'bf' then
            triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"hit"}) and 'hit' or 'hurt', 'BF')
        elseif player == 'gf' then
            triggerEvent('Play Animation', callMethod("gf.animation.exists", {"hit"}) and 'hit' or 'hurt', 'GF')
        else
            triggerEvent('Play Animation', callMethod("boyfriend.animation.exists", {"hit"}) and 'hit' or 'hurt', 'BF')
            triggerEvent('Play Animation', callMethod("gf.animation.exists", {"hit"}) and 'hit' or 'hurt', 'GF')
        end

        addHealth(-0.3)
    end
end

function opponentNoteHit(i,d,t,s)
    if curStep > 464 then
        triggerEvent('Play Animation', getProperty('singAnimations['..d..']')..'-alt', 'Dad')
    end
end