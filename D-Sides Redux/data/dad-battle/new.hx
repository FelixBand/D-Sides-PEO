var trippy_shader;
var high_shader;

var dark_lighting:FlxSprite;
var orange_lighting:FlxSprite;

function onCreatePost()  {
    dark_lighting = new FlxSprite().makeGraphic(1300, 720, 0xFF843b00);
	dark_lighting.cameras = [camHUD];
	dark_lighting.blend = 14;
	dark_lighting.alpha = 0.001;
	add(dark_lighting);

	orange_lighting = new FlxSprite().makeGraphic(1300, 720, 0xFF003ed9);
	orange_lighting.blend = 14;
	orange_lighting.cameras = [camHUD];
	orange_lighting.alpha = 0.001;
	add(orange_lighting);

	if (ClientPrefs.data.shaders) {
		trippy_shader = game.createRuntimeShader('trippy');
		trippy_shader.setFloat('darkness', 0.55);

		high_shader = game.createRuntimeShader('high');
	
		game.camGame.setFilters([new ShaderFilter(high_shader),new ShaderFilter(trippy_shader)]);
	}

	return;
}

var darkLights:Bool = false;
var shrooms_amt:Float = 0;
var dadbattle_chorus:Bool = false;
var high_timer:Float = 0;
var high_effectiveness:Float = 0;
var beatboxing_on:Bool = false;

function onUpdate(elapsed) {
	if (!ClientPrefs.data.lowQuality) {
		if (darkLights) {
			if (ClientPrefs.data.flashing) {
				shrooms_amt = FlxMath.lerp(shrooms_amt, 5, FlxMath.bound(elapsed * 0.75, 0, 1));
				dark_lighting.alpha = FlxMath.lerp(dark_lighting.alpha, 0.7, FlxMath.bound(elapsed * 2.45, 0, 1));
			}
		} else if (dadbattle_chorus) {
			if (ClientPrefs.data.flashing) {
				shrooms_amt = FlxMath.lerp(shrooms_amt, 5, FlxMath.bound(elapsed * 0.75, 0, 1));
				dark_lighting.alpha = FlxMath.lerp(dark_lighting.alpha, 0.2, FlxMath.bound(elapsed * 2.45, 0, 1));
			}
		} else {
			if (ClientPrefs.data.flashing) {
				dark_lighting.alpha = FlxMath.lerp(dark_lighting.alpha, 0, FlxMath.bound(elapsed * 1.7, 0, 1));
				shrooms_amt = FlxMath.lerp(shrooms_amt, 0, FlxMath.bound(elapsed * 4.45, 0, 1));
			}
		}

		if (ClientPrefs.data.shaders) {
			high_timer += elapsed;

			high_shader.setFloat('iTime', high_timer);
			high_shader.setFloat('effectiveness', high_effectiveness);

			trippy_shader.setFloat('iTime', high_timer);
			trippy_shader.setFloat('intensity', shrooms_amt);
		}
	}

	if (beatboxing_on)
		defaultCamZoom = FlxMath.lerp(game.defaultCamZoom, 0.9, FlxMath.bound(elapsed * 0.7, 0, 1));

	return;
}

function onEvent(eventName, value1, value2) {
	switch (eventName) {		
		case 'Song Events':
			switch (value1) {
				case 'Beatboxing':
					if (value2.toLowerCase() == 'on') beatboxing_on = true; else beatboxing_on = false;

				case 'Dark Lighting':
					darkLights = !darkLights;

					switch (darkLights) {
						case true:
							game.defaultCamZoom = 0.75;
							FlxTween.tween(game, {defaultCamZoom: 1.17}, 4.31, {
								ease: FlxEase.quadIn,
								onComplete: function(tween:FlxTween) {
									FlxTween.tween(game, {defaultCamZoom: 0.6}, 0.25, {ease: FlxEase.quartIn});
								}
							});

						case false:
							game.defaultCamZoom = 0.6;
							game.isCameraOnForcedPos = false;
					}

				case 'Audience Rising':
						FlxTween.tween(camGame, {zoom: defaultCamZoom + 0.02}, 8, {ease: FlxEase.quadInOut});
						FlxTween.tween(camFollow, {y: camFollow.y + 70}, 9, {ease: FlxEase.smootherStepOut});

				case 'chorus':
						dadbattle_chorus = !dadbattle_chorus;
						trippy_shader.setFloat('darkness', 0.4);
				case 'Ending':
						game.isCameraOnForcedPos = true;
						FlxTween.tween(camFollow, {x: (gf.getMidpoint().x + (gf.cameraPosition[0] + girlfriendCameraOffset[0])), y: 450}, 0.3, {ease: FlxEase.quartOut});
						FlxTween.tween(game, {defaultCamZoom: defaultCamZoom + 0.08}, 0.35, {ease: FlxEase.elasticOut});

						new FlxTimer().start(3.5, () -> {
							camGame.fade(FlxColor.BLACK, 1.5, false);
						});
			}
	}

	return;
}