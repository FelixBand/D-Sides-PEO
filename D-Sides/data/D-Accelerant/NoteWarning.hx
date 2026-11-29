import flixel.group.FlxTypedGroup;

var noteWarning;
var warning;
var decoyNote;
var char = 'pico';
var note = 'bullet/NOTE_assets';
var sSize = Conductor.stepCrotchet / 1000;
var delay = 1;

function onCreatePost() {
	char = getChar();
	note = getNote();
	delay = getDelay();

	warning = new FlxSprite();
	warning.frames = Paths.getSparrowAtlas('UI/game/NoteWarnings');
	warning.animation.addByPrefix(char, char, 24, true);
	warning.animation.play(char);
	warning.screenCenter(0x01);
	warning.alpha = 0.001;
	warning.cameras = [camHUD];
	add(warning);

	decoyNote = new FlxSprite();
	decoyNote.frames = Paths.getSparrowAtlas('UI/game/notes/' + note);
	decoyNote.animation.addByPrefix('idle', 'green', 24, true);
	decoyNote.animation.play('idle');
	decoyNote.setPosition((warning.width - decoyNote.width) / 2, warning.y);
	decoyNote.y += 100;
	decoyNote.alpha = 0.001;
	decoyNote.screenCenter(0x01);
	decoyNote.cameras = [camHUD];
	add(decoyNote);

	return;
}

function getChar() {
	var fuck = '';
	switch (PlayState.SONG.song.toLowerCase()) {
		case 'd-milk':
			fuck = 'mitee';
		case 'd-accelerant':
			fuck = 'hank';
		case 'd-try harder':
			fuck = 'mighty';
		default:
			fuck = 'pico';
	}

	return fuck;
}

function getNote() {
	var fuck = '';
	switch (char) {
		case 'hank':
			fuck = 'accel/NOTE_assets';
		case 'mitee':
			fuck = 'gum/NOTE_assets';
		case 'pico':
			fuck = 'bullet/NOTE_assets';
		case 'mighty':
			fuck = 'ice/NOTE_assets';
	}

	return fuck;
}

function getDelay() {
	var del = 0;

	switch (char) {
		case 'mighty':
			del = 26;
		case 'mitee':
			del = 15;
		default:
			del = 0;
	}

	return del;
}

function onSongStart() {
	new FlxTimer().start(0.001, () -> {
		FlxTween.tween(decoyNote, {y: ClientPrefs.data.downScroll ? 0 : FlxG.height - 275, alpha: 1}, 0.6, {startDelay: 0.125, ease: FlxEase.linear});
		FlxTween.tween(warning, {y: ClientPrefs.data.downScroll ? 0 : FlxG.height - 275, alpha: 1}, 0.6, {ease: FlxEase.linear});

		new FlxTimer().start((2), () -> {
			FlxTween.tween(warning, {alpha: 0}, 3);
			FlxTween.tween(decoyNote, {alpha: 0}, 3);

			new FlxTimer().start(6, () -> {
				warning.destroy();
				decoyNote.destroy();
			});
		});
	});

	return;
}
