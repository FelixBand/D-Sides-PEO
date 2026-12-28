function onEvent(name, value1, value2, strumTime)
	if name == 'video' then
		runHaxeCode([[
			game.startVideo(']]..value1..[[',true,false,false,true);
			game.videoCutscene.camera = game.camHUD;
			game.remove(game.videoCutscene);
			game.insert(0,game.videoCutscene);
		]])
	end
end

function onPause()
	callMethod('videoCutscene.pause', {});
end

function onResume()
	callMethod('videoCutscene.resume', {});
end

function onFocus()
	if not getProperty('paused') then
		callMethod('videoCutscene.resume', {});
	end
end

function onFocusLost()
	if not getProperty('paused') then
		callMethod('videoCutscene.pause', {});
	end
end