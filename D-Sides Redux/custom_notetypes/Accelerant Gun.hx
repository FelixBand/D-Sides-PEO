import funkin.backend.Conductor;

var bl:FlxSprite;
var whit:FlxSprite;

function onCreatePost() {
	bl = new FlxSprite().makeGraphic(1300, 720, 0xFFFFFFFF);
    bl.alpha = 0.001;
    bl.cameras = [camHUD];
    bl.blend = 0;
    add(bl);

	whit = new FlxSprite().makeGraphic(1300, 720, 0xFF00FFFF);
    whit.alpha = 0.001;
    whit.cameras = [camHUD];
    whit.blend = 0;
    add(whit);

	return;
}

var sSize = Conductor.stepCrochet / 1000;

function onSpawnNote(note) {
	if(note.noteType != "Accelerant Gun") return;

	note.hitCausesMiss = false;
	note.noAnimation = true;
	note.texture = 'UI/game/notes/accel/NOTE_assets';
	note.rgbShader.r = 0xFFfe600;
	note.rgbShader.g = 0xFFFFFFFF;
	note.rgbShader.b = 0xFF7d6919;
	note.rgbShader.enabled = false;

	return;
}

var game = PlayState.instance;

function noteMiss(note) {
	if (note.noteType == 'Accelerant Gun')
		game.health -= 0.25;
	
	return;
}

var dodge_notes:Array<String> = ['sing_dodgeLEFT', 'sing_dodgeDOWN', 'sing_dodgeUP', 'sing_dodgeRIGHT'];

function goodNoteHit(note) {
	if (note.noteType == 'Accelerant Gun') {
		boyfriend.playAnim(dodge_notes[note.noteData], true);
		boyfriend.holdTimer = 0;
	}

	return;
}

function opponentNoteHit(note) {
	if (note.noteType == 'Accelerant Gun'){
		shoot();
		var poop = (StringTools.replace(dodge_notes[note.noteData], 'dodge', 'shoot'));
		dad.playAnim(poop, true);
		dad.holdTimer = 0;

		boyfriend.playAnim(dodge_notes[note.noteData], true);
		boyfriend.holdTimer = 0;

		FlxTween.cancelTweensOf(whit);
        whit.alpha = 0.3;
        FlxTween.tween(whit, {alpha: 0}, 0.4);

		FlxTween.cancelTweensOf(bl);
        bl.alpha = 0.1;
        FlxTween.tween(bl, {alpha: 0}, 0.4);
	}

	return;
}

var poop = 1;
function shoot() {
	FlxTween.cancelTweensOf(camGame, ['angle']);
	camGame.zoom += 0.0625 / 4;
	camGame.angle = 4 * poop;
	poop *= -1;
	FlxTween.tween(camGame, {angle: 0}, sSize * 2, {ease: FlxEase.quartOut});

	return;
}
