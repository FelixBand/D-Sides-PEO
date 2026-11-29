import flixel.math.FlxAngle;

var dadbattle_chorus:Bool = false;

function onUpdate(elapsed) {
	if (!ClientPrefs.data.lowQuality) {
		if (dadbattle_chorus) {
			if (ClientPrefs.data.flashing) {
				game.getLuaObject("light").alpha = FlxMath.lerp(game.getLuaObject("light").alpha, 0.15, FlxMath.bound(elapsed * 1.45, 0, 1));
			}
		} else {
			if (ClientPrefs.data.flashing) {
				game.getLuaObject("light").alpha = FlxMath.lerp(game.getLuaObject("light").alpha, 0.05, FlxMath.bound(elapsed * 1.45, 0, 1));
			}
		}
	}

    return;
}

function setAudienceCheer(cheer:Bool) {
    if (cheer) {
		game.getLuaObject("light").alpha = ClientPrefs.data.flashing ? (dadbattle_chorus ? 0.8 : 0.6) : 0;
		game.getLuaObject("audience").setPosition(-490, 730);
		game.getLuaObject("audience").animation.play('cheer', true);
		FlxTween.tween(game.getLuaObject("audience"), {y:  710}, Conductor.stepCrotchet * 0.004, {
			ease: FlxEase.quadOut,
			onComplete: function(poop:FlxTween) {
				FlxTween.tween(game.getLuaObject("audience"), {y: 730}, Conductor.stepCrotchet * 0.004, {ease: FlxEase.quadIn});
			}
		});

		FlxG.camera.zoom += 0.015;
		camHUD.zoom += 0.03;
	} else if (game.getLuaObject("audience").animation.curAnim.name == 'cheer') {
		game.getLuaObject("audience").setPosition(-300, 730);
		game.getLuaObject("audience").animation.play('idle');
	}

    return;
}

var audienceCheer:Bool = false;

function onBeatHit() {
    if (PlayState.SONG.song == 'D-Dad Battle') {
        if ((curBeat + 1) % 2 == 0) {
            if (audienceCheer) {
                game.callOnHScript('setAudienceCheer', [true]);
            } else {
                game.callOnHScript('setAudienceCheer', [false]);
            }
        }
    }

	return;
}

function onEvent(eventName, value1, value2) {
	switch (eventName) {
        case 'Song Events':
			switch (value1) {
                case 'chorus':
					dadbattle_chorus = !dadbattle_chorus;

                case 'Audience Rising':
                    if (!ClientPrefs.data.lowQuality)
                        FlxTween.tween(game.getLuaObject("audience"), {y: 730}, 8.7, {ease: FlxEase.smootherStepOut});

                case 'Audience Cheer':
						audienceCheer = !audienceCheer;

						if (audienceCheer) game.callOnHScript('setAudienceCheer', [true]);
            }
    }

    return;
}

function onCreatePost() {
    if (ClientPrefs.data.shaders && PlayState.SONG.song == 'D-Dad Battle'){
        var papa = game.createRuntimeShader('DropShadow');
        papa.setFloat('brightness', 0);
        papa.setFloat('hue', 0);
        papa.setFloat('contrast', 0);
        papa.setFloat('saturation', 0);
        papa.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        papa.setFloat('ang', FlxAngle.asRadians(45));
        papa.setFloat('dist', 15);
        papa.setFloat('str', 1);
        papa.setFloat('thr', 0.1);
        papa.setFloat('AA_STAGES', 2);
        game.dad.shader = papa;

        var polo = game.createRuntimeShader('DropShadow');
        polo.setFloat('brightness', 0);
        polo.setFloat('hue', 0);
        polo.setFloat('contrast', 0);
        polo.setFloat('saturation', 0);
        polo.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        polo.setFloat('ang', FlxAngle.asRadians(135));
        polo.setFloat('dist', 15);
        polo.setFloat('str', 1);
        polo.setFloat('thr', 0.1);
        polo.setFloat('AA_STAGES', 2);
        game.boyfriend.shader = polo;

        var pola = game.createRuntimeShader('DropShadow');
        pola.setFloat('brightness', 0);
        pola.setFloat('hue', 0);
        pola.setFloat('contrast', 0);
        pola.setFloat('saturation', 0);
        pola.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        pola.setFloat('ang', FlxAngle.asRadians(90));
        pola.setFloat('dist', 15);
        pola.setFloat('str', 1);
        pola.setFloat('thr', 0.1);
        pola.setFloat('AA_STAGES', 2);
        game.gf.shader = pola;
    }

    return;
}


function onUpdatePost(){
    if (ClientPrefs.data.shaders && PlayState.SONG.song == 'D-Dad Battle'){
        game.dad.shader.setFloatArray('uFrameBounds', [dad.frame.uv.x, dad.frame.uv.y, dad.frame.uv.width, dad.frame.uv.height]);
        game.dad.shader.setFloat('angOffset', FlxAngle.asRadians(dad.frame.angle));

        game.boyfriend.shader.setFloatArray('uFrameBounds', [boyfriend.frame.uv.x, boyfriend.frame.uv.y, boyfriend.frame.uv.width, boyfriend.frame.uv.height]);
        game.boyfriend.shader.setFloat('angOffset', FlxAngle.asRadians(boyfriend.frame.angle));

        game.gf.shader.setFloatArray('uFrameBounds', [gf.frame.uv.x, gf.frame.uv.y, gf.frame.uv.width, gf.frame.uv.height]);
        game.gf.shader.setFloat('angOffset', FlxAngle.asRadians(gf.frame.angle));
    }

    return;
}