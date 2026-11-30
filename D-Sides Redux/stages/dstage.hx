import flixel.math.FlxAngle;
import online.GameClient;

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

var papa = new shaders.DropShadow();

function setDadShaderPreset(char){
    papa.baseBrightness = 0;
    papa.baseHue = 0;
    papa.baseContrast = 0;
    papa.baseSaturation = 0;
    papa.color = [0.43, 0.45, 0.34];
    papa.angle = FlxAngle.asRadians(45);
    char.shader = papa;

    return;
}

var polo = new shaders.DropShadow();

function setBfShaderPreset(char){
    polo.baseBrightness = 0;
    polo.baseHue = 0;
    polo.baseContrast = 0;
    polo.baseSaturation = 0;
    polo.color = [0.43, 0.45, 0.34];
    polo.angle = FlxAngle.asRadians(135);

    char.shader = polo;

    return;
}

var pola = new shaders.DropShadow();

function setGfShaderPreset(char){
    pola.baseBrightness = 0;
    pola.baseHue = 0;
    pola.baseContrast = 0;
    pola.baseSaturation = 0;
    pola.color = [0.43, 0.45, 0.34];
    pola.angle = FlxAngle.asRadians(90);
    char.shader = pola;

    return;
}

function onCreatePost() {
    if (PlayState.SONG.song == 'Dad Battle') {
        if (ClientPrefs.data.shaders){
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
            }
            else{
                setDadShaderPreset(game.dad);
                setBfShaderPreset(game.boyfriend);
            }
        }
    }

    return;
}

function updateShadow(char){
    char.shader.updateFrameInfo([char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);

    return;
}

function onUpdatePost(){
    if (PlayState.SONG.song == 'Dad Battle') {
        if (ClientPrefs.data.shaders){
            updateShadow(game.gf);
            if (GameClient.isConnected()){
                var dadBot = true;
                var bfBot = true;
                for (player in game.characters){
                    if (player.bfSide != true){
                        bfBot = false;
                        updateShadow(player);
                    } else {
                        dadBot = false;
                        updateShadow(player);
                    }
                }
                if (dadBot) updateShadow(game.dad);
                if (bfBot) updateShadow(game.boyfriend);
            }
            else{
                updateShadow(game.dad);
                updateShadow(game.boyfriend);
            }
        }
    }

    return;
}