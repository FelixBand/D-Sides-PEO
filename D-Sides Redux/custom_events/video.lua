--[[
MID-SONG VIDEO BY TECHNIKTIL
PLEASE CREDIT ME IF YOU USE IT

also credit BaranMuzu cuz they cool lmao
]]

cachedVideos = {};
curVideoPlaying = '';

function preEvent(name, value1, value2, strumTime)
	if name == 'video' and value1 ~= 'destroy' and not lowQuality then
		makeLuaSprite(value1..'_videoSpr', nil, 0, 0)
		setObjectCamera(value1..'_videoSpr', 'camHUD');
		setProperty(value1..'_videoSpr.visible', false);
		addLuaSprite(value1..'_videoSpr', false);

		local instanceName = value1..'_video';
		local path = callMethodFromClass('backend.Paths', 'video', {value1});

		createInstance(instanceName, 'hxcodec.flixel.FlxVideo');
		callMethod(instanceName..'.play', {path});
		callMethod(instanceName..'.pause', {});
		setProperty(instanceName..'.alpha', 0);

		-- sadly this is needed 😭
		-- cuz i think there is no way of making functions inside functions and calling them in a haxe way
		runHaxeCode([[
			var video = game.variables.get("]]..instanceName..[[");
			var videoSpr = game.modchartSprites.get("]]..value1..[[_videoSpr");

			if (FlxG.signals.focusGained.has(video.resume))
				FlxG.signals.focusGained.remove(video.resume);

			if (FlxG.signals.focusLost.has(video.pause))
				FlxG.signals.focusLost.remove(video.pause);

			video.onTextureSetup.add(function() {
				video.rate = game.playbackRate;

				videoSpr.loadGraphic(video.bitmapData);
				videoSpr.setGraphicSize(FlxG.width, FlxG.height);
				videoSpr.updateHitbox();
			});

			video.onEndReached.add(function()
			{
				video.pause();
				video.time = 0;
				videoSpr.visible = false;
			});
		]]);

		cachedVideos[#cachedVideos+1] = value1;
	end
end

function onEvent(name, value1, value2, strumTime)
	if name == 'video' and not lowQuality then
		if value1 == 'destroy' then
			setProperty(curVideoPlaying..'_videoSpr.visible', false);
			callMethod(curVideoPlaying..'_video.pause', {});
			setProperty(curVideoPlaying..'_video.time', 0);
			curVideoPlaying = '';
		else
			setProperty(value1..'_videoSpr.visible', true);
			callMethod(value1..'_video.resume', {});
			curVideoPlaying = value1;
		end
	end
end

function onCreatePost()
	-- would use onEventPushed, but it doesnt work???
	for i = 0,getProperty('eventNotes.length')-1 do
		preEvent(getProperty('eventNotes['..i..'].event'), getProperty('eventNotes['..i..'].value1'), getProperty('eventNotes['..i..'].value2'), getProperty('eventNotes['..i..'].strumTime'));
	end

	runHaxeCode([[
		var callOnFocus:Void->Void = function() {
			parentLua.call("onFocus", []);
		};
		setVar('callOnFocus', callOnFocus);
		FlxG.signals.focusGained.add(callOnFocus);

		var callOnFocusLost:Void->Void = function() {
			parentLua.call("onFocusLost", []);
		};
		setVar('callOnFocusLost', callOnFocusLost);
		FlxG.signals.focusLost.add(callOnFocusLost);
	]]);
end

function destroy()
	for i = 1,#cachedVideos do
		callMethod(cachedVideos[i]..'_video.dispose', {});
	end

	runHaxeCode([[
		FlxG.signals.focusGained.remove(getVar('callOnFocus'));
		FlxG.signals.focusLost.remove(getVar('callOnFocusLost'));
	]]);
end

function onPause()
	if curVideoPlaying ~= '' then
		callMethod(curVideoPlaying..'_video.pause', {});
	end
end

function onResume()
	if curVideoPlaying ~= '' then
		callMethod(curVideoPlaying..'_video.resume', {});
	end
end

function onFocus()
	if curVideoPlaying ~= '' and not getProperty('paused') then
		callMethod(curVideoPlaying..'_video.resume', {});
	end
end

function onFocusLost()
	if curVideoPlaying ~= '' and not getProperty('paused') then
		callMethod(curVideoPlaying..'_video.pause', {});
	end
end