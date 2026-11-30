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

	trippy_shader = game.createRuntimeShader('trippy');
	trippy_shader.setFloat('darkness', 0.55);

	high_shader = game.createRuntimeShader('high');

	if (ClientPrefs.data.shaders) {
		camGame.setFilters([new ShaderFilter(high_shader),new ShaderFilter(trippy_shader)]);
	}

	return;
}

var high_during_fresh:Bool = false;
var beatboxing_on:Bool = false;

function onEvent(eventName, value1, value2) {
	switch (eventName) {
        case 'Song Events':
            if (!ClientPrefs.lowQuality) {
                    switch (value1) {
                        case 'Fresh Dimming':
                            if (value2.toLowerCase() == 'on') high_during_fresh = true; else high_during_fresh = false;

						case 'Beatboxing':
							if (value2.toLowerCase() == 'on') beatboxing_on = true; else beatboxing_on = false;
                    }
            }
    }

	return;
}

var high_timer:Float = 0;
var high_effectiveness:Float = 0;
var shrooms_amt:Float = 0;

function onUpdate(elapsed) {
	if (!ClientPrefs.data.lowQuality) {
		if (ClientPrefs.data.flashing) {
			dark_lighting.alpha = FlxMath.lerp(dark_lighting.alpha, 0, FlxMath.bound(elapsed * 1.7, 0, 1));
			shrooms_amt = FlxMath.lerp(shrooms_amt, 0, FlxMath.bound(elapsed * 4.45, 0, 1));
		}

		if (high_during_fresh) {
			orange_lighting.alpha = FlxMath.lerp(orange_lighting.alpha, 0.25, FlxMath.bound(elapsed * 1.45, 0, 1));
			high_effectiveness = FlxMath.lerp(high_effectiveness, 0.17, FlxMath.bound(elapsed * 1.45, 0, 1));
		} else {
			orange_lighting.alpha = FlxMath.lerp(orange_lighting.alpha, 0.03, FlxMath.bound(elapsed * 1.45, 0, 1));
			high_effectiveness = FlxMath.lerp(high_effectiveness, 0, FlxMath.bound(elapsed * 1.45, 0, 1));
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
		game.defaultCamZoom = FlxMath.lerp(game.defaultCamZoom, 0.9, FlxMath.bound(elapsed * 0.7, 0, 1));

	return;
}