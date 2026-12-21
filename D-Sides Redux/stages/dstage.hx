import online.GameClient;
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
    if (PlayState.SONG.song == 'Dad Battle') {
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
	if (eventName == 'Song Events') {
		if (value1 == 'chorus') {
			dadbattle_chorus = !dadbattle_chorus;
		}

		if (value1 == 'Audience Rising') {
			if (!ClientPrefs.data.lowQuality) {
				FlxTween.tween(game.getLuaObject("audience"), {y: 730}, 8.7, {ease: FlxEase.smootherStepOut});
			}
		}

		if (value1 == 'Audience Cheer') {
			audienceCheer = !audienceCheer;
			if (audienceCheer) game.callOnHScript('setAudienceCheer', [true]);
		}
	}

    return;
}

function setDadShaderPreset(char){
	if (ClientPrefs.data.shaders) {
		var papa = game.createRuntimeShader('drop');
        papa.setFloat('ang', FlxAngle.asRadians(45));
        papa.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        papa.setFloat('dist', 12);
		papa.setFloat('thr', 0.1);
		papa.setFloat('str', 1);
        char.shader = papa;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
	}

	char.color = 0xff7266c1;

	return;
}

function setBfShaderPreset(char){
	if (ClientPrefs.data.shaders) {
		var polo = game.createRuntimeShader('drop');
        polo.setFloat('ang', FlxAngle.asRadians(135));
        polo.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        polo.setFloat('dist', 15);
		polo.setFloat('thr', 0.1);
		polo.setFloat('str', 1);
        char.shader = polo;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
	}

	char.color = 0xff7266c1;

	return;
}

function setGfShaderPreset(char){
    if (ClientPrefs.data.shaders) {
        var pola = game.createRuntimeShader('drop');
        pola.setFloat('ang', FlxAngle.asRadians(90));
        pola.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        pola.setFloat('dist', 15);
		pola.setFloat('thr', 0.1);
		pola.setFloat('str', 1);
        char.shader = pola;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
    }

    char.color = 0xff7266c1;

    return;
}

function onCreatePost() {
	if (PlayState.SONG.song == 'Dad Battle' || PlayState.SONG.song == 'Bobos Chicken') {
		setGfShaderPreset(game.gf);
		if (GameClient.isConnected()){
			var dadBot = true;
			var bfBot = true;
			for (player in game.characters){
				if (player.bfSide != true){
					bfBot = false;
					setBfShaderPreset(player);
				} else {
					dadBot = false;
					setDadShaderPreset(player);
				}
			}
			if (dadBot) setDadShaderPreset(game.dad);
			if (bfBot) setBfShaderPreset(game.boyfriend);
		}else{
			setDadShaderPreset(game.dad);
			setBfShaderPreset(game.boyfriend);
		}
	}

	return;
}