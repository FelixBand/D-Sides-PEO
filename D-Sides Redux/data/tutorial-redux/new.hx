var gfNote:FlxSprite;
var notePalette = new shaders.RGBPalette();
var angles = [-90, 180, 0, 90];

var fuck = 0;
var high_effectiveness:Float = 0;
var rainbow = false;
var hue;
var high;

var iconPath = game.dad.custom ? Paths.image('../' + game.dad.modDir + '/images/icons/icon-' + game.dad.healthIcon) : Paths.image('icons/icon-' + game.dad.healthIcon);

function onUpdate(elapsed){
	if (ClientPrefs.data.shaders) {
		if (rainbow && ClientPrefs.data.flashing) {
			fuck += 0.005 * (elapsed * 60);
			if (fuck >= 2)
				fuck = 0;
			hue.setFloat('hue', fuck);
		}

		high.setFloat('iTime', Conductor.songPosition / 1000);
		high.setFloat('effectiveness', high_effectiveness);
		high_effectiveness = FlxMath.lerp(high_effectiveness, rainbow ? 0.125 : 0, FlxMath.bound(elapsed * 3, 0, 1));
	}

	return;
}

function onBeatHit() {
	if (!ClientPrefs.data.lowQuality) {
		if (rainbow) {
			high_effectiveness += 0.1;
		}
	}

	return;
}

function onStepHit() {
	if (curStep == 358) {
		iconP2.loadIcon(iconPath);
		healthBar.leftBar.color = FlxColor.fromRGB(dad.healthColorArray[0], dad.healthColorArray[1], dad.healthColorArray[2]);
	}

	if (curStep == 384) {
		rainbow = true;

		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing) {
			FlxTween.num(0, 0.475, 2, {ease: FlxEase.linear}, function(num:Float) {
				hue.setFloat('hueBlend', num);
			});
		}
	}

	if (curStep == 624) {
		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing) {
			FlxTween.num(0.475, 0, 2, {
				onUpdate: (t) -> {
					hue.setFloat('hueBlend', t.value);
				},
				onComplete: () -> {
					rainbow = false;
				}
			});
		}
	}

	return;
}

function onCreatePost(){
	gfNote = new FlxSprite(gf.getMidpoint().x - (gf.width / 2), gf.getMidpoint().y - (gf.height / 3)).loadGraphic(Paths.image('UI/dsidesuparrow'));
    gfNote.alpha = 0.001;
	game.add(gfNote);

	if (ClientPrefs.data.shaders) {
		gfNote.shader = notePalette.shader;

		hue = game.createRuntimeShader('blue');
    	hue.setFloat('hueBlend', 0);
		hue.setFloat('pix', 0.1);

		high = game.createRuntimeShader('high');

		camGame.setFilters([new ShaderFilter(hue), new ShaderFilter(high)]);
	}

	iconP2.changeIcon('gf-d');
	healthBar.leftBar.color = 0xf9785f;

	return;
}

function opponentNoteHit(note) {
	if (note.noteType == 'GF Sing' && curBeat < 88) {
		FlxTween.cancelTweensOf(gfNote);

		FlxTween.tween(gfNote, {alpha: 0.8, angle: angles[note.noteData]}, 0.3, {ease: FlxEase.quintOut});
		FlxTween.tween(gfNote, {alpha: 0.001}, 0.5, {ease: FlxEase.circOut, startDelay: 0.9});

		FlxTween.cancelTweensOf(notePalette);

		FlxTween.color(notePalette, 0.3, notePalette.r, note.rgbShader.r, {
			ease: FlxEase.quintOut,
			onUpdate: (t) -> {
				notePalette.r = t.color;
			}
		});
		FlxTween.color(notePalette, 0.3, notePalette.g, note.rgbShader.g, {
			ease: FlxEase.quintOut,
			onUpdate: (t) -> {
				notePalette.g = t.color;
			}
		});
		FlxTween.color(notePalette, 0.3, notePalette.b, note.rgbShader.b, {
			ease: FlxEase.quintOut,
			onUpdate: (t) -> {
				notePalette.b = t.color;
			}
		});
	}

	return;
}