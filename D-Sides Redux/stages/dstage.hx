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