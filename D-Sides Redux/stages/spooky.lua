-- ughhhhhhhh fffffuck me (please)

local dark = false
local useBlue = false
local automatedStrikes = true
local nextStrike = -1
local lightningTimer = 0.9
local blueDriven = false
local countdownDelayed = false

local darkChars = {'bf_dark', 'gf_dark', 'kids_dark'}
local darkTags = {'bf_dark', 'gf_dark', 'kids_dark', 'bgdark'}
local redShaderTags = {'bgdark', 'bgFaces', 'eyeball', 'bf_dark', 'gf_dark', 'kids_dark'}

local function lower(s) return string.lower(s or '') end

local function makeStageSprite(tag, x, y, name)
	makeAnimatedLuaSprite(tag, 'backgrounds/week2/week2', x, y)
	addAnimationByPrefix(tag, name, name, 24, false)
	playAnim(tag, name)
end

local function setBlue(v)
	if not useBlue then return end
	runHaxeCode(string.format("game.variables.get('blueShader').setFloat('hueBlend', %f);", v))
end

-- tween hueBlend by tweening the alpha of a hidden dummy sprite and reading it every frame
local function tweenBlue(from, to, duration)
	if not useBlue then return end
	setProperty('blueMix.alpha', from)
	doTweenAlpha('blueMixTween', 'blueMix', to, duration, 'linear')
	blueDriven = true
end

local function makeDarkChar(tag, charName, realTag, isPlayer)
	runHaxeCode(string.format([[
		import objects.Character;
		var real = game.%s;
		var grp = game.%sGroup;
		var c = new Character(real.x - grp.x, real.y - grp.y, '%s', %s);
		c.scrollFactor.set(real.scrollFactor.x, real.scrollFactor.y);
		c.flipX = real.flipX;
		c.alpha = 0;
		grp.add(c);
		game.variables.set('%s', c);
	]], realTag, realTag, charName, tostring(isPlayer), tag))
end

local function setAlpha(tag, v) setProperty(tag .. '.alpha', v) end

local function charCamPos(name)
	local x = getMidpointX(name)
	local y = getMidpointY(name) - 100
	if name == 'boyfriend' then
		x = x - 100 + getProperty('boyfriend.cameraPosition[0]') + getProperty('boyfriendCameraOffset[0]')
		y = y + getProperty('boyfriend.cameraPosition[1]') + getProperty('boyfriendCameraOffset[1]')
	else
		x = x + 150 + getProperty('dad.cameraPosition[0]') + getProperty('opponentCameraOffset[0]')
		y = y + getProperty('dad.cameraPosition[1]') + getProperty('opponentCameraOffset[1]')
	end
	return x, y
end

local function snapCamToPos(x, y)
	setProperty('isCameraOnForcedPos', true)
	setProperty('camFollow.x', x)
	setProperty('camFollow.y', y)
	setProperty('camGame.scroll.x', x - screenWidth / 2)
	setProperty('camGame.scroll.y', y - screenHeight / 2)
end

---------------------------------------------------------------- setup

function onCreate()
	local song = lower(songName)
	dark = (song == 'south') or (song == 'ghastly')

	makeStageSprite('bg', -500, -270, 'week_22')
	scaleObject('bg', 1.2, 1.2)
	addLuaSprite('bg', false)

	if dark and not lowQuality then
		initLuaShader('darkRed')

		makeStageSprite('bgdark', -500, -270, 'week_2dark')
		scaleObject('bgdark', 1.2, 1.2)
		setAlpha('bgdark', 0)
		addLuaSprite('bgdark', false)

		makeStageSprite('window', 1350, 870, 'week2_window')
		scaleObject('window', 1.2, 1.2)
		setAlpha('window', 0)
		addLuaSprite('window', false)

		makeStageSprite('bgFaces', 300, -200, 'faces')
		addAnimationByPrefix('bgFaces', 'idle', 'faces', 24, true)
		playAnim('bgFaces', 'idle')
		setAlpha('bgFaces', 0)
		addLuaSprite('bgFaces', false)

		makeLuaSprite('eyeball', 'backgrounds/week2/eyeball', -180, 400)
		setAlpha('eyeball', 0)
		addLuaSprite('eyeball', false)

		-- red tint starts disabled (amount = 0) until the 'Red' event
		for _, t in ipairs({'bgdark', 'bgFaces', 'eyeball'}) do
			setSpriteShader(t, 'darkRed')
			setShaderFloat(t, 'amount', 0)
		end
	end

	-- dummy sprite used only to drive tweens for the blue shader
	makeLuaSprite('blueMix', nil, 0, 0)
	setAlpha('blueMix', 0)
end

function onStartCountdown()
	-- Spookeez waits 0.9s before the countdown (skipped) begins
	if lower(songName) == 'spookeez' and not countdownDelayed then
		countdownDelayed = true
		runTimer('spookeezStart', 0.9)
		return Function_Stop
	end
	return Function_Continue
end

function onCreatePost()
	addLuaScript('data/scripts/achievements/Week_2') -- needs its own Lua port too

	local song = lower(songName)

	if song == 'spookeez' then
		local x, y = charCamPos('boyfriend')
		snapCamToPos(x + 90, y)
		setProperty('camGame.zoom', 1.7)
		setProperty('camGame.visible', false)
		setProperty('camHUD.alpha', 0)
	end

	if dark and not lowQuality then
		makeDarkChar('gf_dark', 'gf-costume-dark', 'gf', false)
		makeDarkChar('bf_dark', 'bf-costume-dark', 'boyfriend', true)
		makeDarkChar('kids_dark', 'spooky-dark', 'dad', false)
		for _, t in ipairs({'gf_dark', 'bf_dark', 'kids_dark'}) do
			setSpriteShader(t, 'darkRed')
			setShaderFloat(t, 'amount', 0)
		end
		playAnim('bf_dark', 'idle', true)
	end

	if shadersEnabled then
		useBlue = true
		runHaxeCode([[
			import openfl.filters.ShaderFilter;
			var sh = game.createRuntimeShader('blue');
			sh.setFloat('pix', 0.000001);
			sh.setFloat('hue', 1.2);
			sh.setFloat('hueBlend', 0);
			game.variables.set('blueShader', sh);
			game.camHUD.setFilters([new ShaderFilter(sh)]);
		]])
	end

	if song == 'ghastly' then
		setProperty('camGame.visible', false)
		setBlue(1)
	end
end

---------------------------------------------------------------- song start

function onSongStart()
	local song = lower(songName)

	if song == 'spookeez' then
		local _, by = charCamPos('boyfriend')
		doTweenY('spkCamY', 'camFollow', by + 100, 1.3, 'quartOut')
		doTweenZoom('spkZoomIn', 'camGame', 1.2, 1.8, 'quartOut')

		cameraFlash('camGame', '000000', 1, true)
		setProperty('camGame.visible', true)

		runTimer('spk1', 1.4)
		runTimer('spk2', 5)

	elseif song == 'ghastly' then
		cameraFlash('camGame', '000000', 0.4, true)
		setProperty('camGame.visible', true)
		automatedStrikes = false

		if not lowQuality then
			for _, t in ipairs(darkTags) do setAlpha(t, 1) end
			setAlpha('bgFaces', 1)
			setAlpha('window', 0)
		end

		if useBlue then setBlue(1) end

		for _, c in ipairs({'dad', 'gf', 'boyfriend'}) do
			setAlpha(c, lowQuality and 1 or 0)
		end
	end
end

---------------------------------------------------------------- per frame

function onUpdate(elapsed)
	if blueDriven then
		setBlue(getProperty('blueMix.alpha'))
	end
end

local function mirrorAnim(darkTag, realTag)
	local name = getProperty(realTag .. '.animation.curAnim.name')
	if name == nil then return end
	local frame = getProperty(realTag .. '.animation.curAnim.curFrame') or 0
	playAnim(darkTag, name, true, false, frame)
end

function onUpdatePost(elapsed)
	if lowQuality or not dark then return end
	mirrorAnim('bf_dark', 'boyfriend')
	mirrorAnim('gf_dark', 'gf')
	mirrorAnim('kids_dark', 'dad')
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if lowQuality or not dark then return end
	if noteType == 'Hey!' then
		playAnim('dad', 'hey', true)
		setProperty('dad.specialAnim', true)
		setProperty('dad.heyTimer', 0.6)
	end
end

function onBeatHit()
	if lowQuality then return end
	if curBeat == nextStrike and automatedStrikes then
		strikeLightning()
	end
end

---------------------------------------------------------------- lightning

function strikeLightning()
	if lowQuality then return end

	playSound('thunder_' .. getRandomInt(1, 2), 0.4)

	for _, c in ipairs({'boyfriend', 'gf'}) do
		playAnim(c, 'scared', true)
		setProperty(c .. '.specialAnim', true)
		setProperty(c .. '.heyTimer', 1.6)
	end

	-- the original script errors out here on non-dark songs (dark objects are null),
	-- so on Spookeez a strike is just the scared anim. Same behaviour here.
	if not dark then return end

	for _, c in ipairs({'dad', 'gf', 'boyfriend'}) do setAlpha(c, 1) end

	for _, t in ipairs(darkTags) do
		setAlpha(t, 0)
		doTweenAlpha(t .. 'LightningIn', t, 1, lightningTimer, 'linear')
	end

	if useBlue then
		setBlue(0)
		tweenBlue(0, 1, lightningTimer * 1.4)
	end

	setAlpha('bgFaces', 0)
	runTimer('facesIn', lightningTimer * 1.4)

	setAlpha('window', 1)
	doTweenAlpha('windowOut', 'window', 0, lightningTimer, 'linear')

	runTimer('lightningEnd', lightningTimer)

	nextStrike = curBeat + getRandomInt(14, 20)
end

---------------------------------------------------------------- events

function onEvent(eventName, value1, value2)
	if eventName == 'BlackOut' then
		if flashingLights and lower(songName) ~= 'ghastly' then
			cameraFlash('camGame', 'FFFFFF', 1)
		end
		strikeLightning()
	end

	if eventName == 'Song Events' then
		if value1 == 'white' then
			if lowQuality then return end
			setProperty('camZoomingMult', 1.4)

			for _, c in ipairs({'dad', 'gf', 'boyfriend'}) do setAlpha(c, 1) end
			for _, t in ipairs(darkTags) do
				doTweenAlpha(t .. 'WhiteOut', t, 0, 2, 'linear')
			end

			setAlpha('bgFaces', 1)
			doTweenAlpha('facesWhiteOut', 'bgFaces', 0, 2, 'linear')

			setAlpha('window', 0)
			doTweenAlpha('windowWhiteIn', 'window', 1, 2, 'linear')

			if useBlue then tweenBlue(1, 0, 2) end

		elseif value1 == 'beats' then
			-- 'beatsPerZoom' only exists on some forks; harmless if it doesn't
			setProperty('beatsPerZoom', tonumber(value2))

		elseif value1 == 'Red' then
			if lowQuality then return end

			setProperty('camGame.zoom', getProperty('camGame.zoom') + 0.1)
			for _, t in ipairs(redShaderTags) do
				setShaderFloat(t, 'amount', 1)
			end

			setAlpha('eyeball', 0.2625)
			doTweenAlpha('eyeballOut', 'eyeball', 0, 0.8, 'linear')

			lightningTimer = 0.4
			cameraFlash('camGame', 'FFFFFF', 0.5)
			strikeLightning()

			runTimer('hudFade', 0.2)
		end
	end
end

---------------------------------------------------------------- timers

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'spookeezStart' then
		setProperty('skipCountdown', true)
		startCountdown()

	elseif tag == 'spk1' then
		local dx, dy = charCamPos('dad')
		doTweenX('spkCamX', 'camFollow', dx, 0.32, 'circOut')
		doTweenY('spkCamY2', 'camFollow', dy, 0.32, 'circOut')
		doTweenZoom('spkZoomOut', 'camGame', 0.8, 1.8, 'quartOut')

	elseif tag == 'spk2' then
		setProperty('isCameraOnForcedPos', false)
		doTweenAlpha('hudIn', 'camHUD', 1, 1, 'linear')

	elseif tag == 'facesIn' then
		doTweenAlpha('facesInTween', 'bgFaces', 1, lightningTimer * 1.4, 'linear')

	elseif tag == 'lightningEnd' then
		for _, c in ipairs({'dad', 'gf', 'boyfriend'}) do setAlpha(c, 0) end

	elseif tag == 'hudFade' then
		cameraFade('camHUD', '000000', 4, false)

	elseif tag == 'gameoverVoiceStart' then
		playSound('gameoverlines/spookykids/sm_gameover_' .. getRandomInt(1, 4), 1, 'gameoverVoice')
	end
end

function onTweenCompleted(tag)
	if tag == 'blueMixTween' then
		blueDriven = false
		setBlue(getProperty('blueMix.alpha'))
	end
end

---------------------------------------------------------------- game over

function onGameOverStart()
	setSoundVolume('', 0.5) -- '' = current music
	runTimer('gameoverVoiceStart', 0.2)
end

function onSoundFinished(tag)
	if tag == 'gameoverVoice' then
		setSoundVolume('', 1)
	end
end

function onGameOverConfirm(retry)
	stopSound('gameoverVoice')
	setSoundVolume('', 1)
end
