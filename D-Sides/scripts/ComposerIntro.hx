/**
 * [ComposerIntro.hx]
 * Script that handles the little graphic to the left of the screen that shows the song name & composer.
 */

import sys.io.File;
import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.tweens.FlxEase;
import funkin.scripting.PluginsManager;
import funkin.utils.WindowUtil;
import funkin.api.DiscordClient;
import funkin.backend.Difficulty;
import tjson.TJSON; // use TJson instead of haxe.Json

var cd:FlxSprite;
var composer_list:String;
var txt_offset:Int = 500;
var camCD:FlxCamera;

var txt_time:Float = 1.2;
var endS = 32;

function loadJson() {
	var path = Paths.modFolders(StringTools.replace('data/' + PlayState.SONG.song.toLowerCase() + '/metadata.json', ' ', '-'));

	if (!FileSystem.exists(path)) {
		return { stuff: [] };
	}

	try {
		var rawJson = File.getContent(path);
		return TJSON.parse(rawJson);
	} catch (e) {
		debugPrint('Metadata JSON error: ' + e);
		return { stuff: [] };
	}

	return;
}

// use TJson instead of Json
var json;

var textbox:FlxSprite;
var songname:FlxText;
var composertxt:FlxText;

/**
 * [onCreatePost()]
 */
function onCreatePost() {
    json = loadJson();

	if (PlayState.startOnTime <= 0 && json != null) {
		camCD = new FlxCamera();
		camCD.bgColor = 0x00000000;

		textbox = new FlxSprite(-txt_offset, 200).makeGraphic(365, 130, FlxColor.BLACK);
		textbox.cameras = [camCD];
		textbox.alpha = 0.7;
		add(textbox);

		songname = new FlxText(textbox.x + 50, textbox.y + 10, 0, PlayState.SONG.song.toUpperCase(), 20);
		songname.scrollFactor.set();
		songname.setFormat(Paths.font("rge.ttf"), 32, FlxColor.WHITE, "LEFT", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		songname.cameras = [camCD];

		if (songname.width > 340) {
			var originalX:Int = textbox.width;
			textbox.makeGraphic(songname.width + 60, 130, FlxColor.BLACK);
			textbox.x -= textbox.width - originalX;
			txt_offset = -textbox.x;
		}

		cd = new FlxSprite(textbox.x + textbox.width - 40, textbox.y - 18).loadGraphic(Paths.image('UI/game/CD'));
		cd.cameras = [camCD];
		cd.scale.set(0.3, 0.3);
		cd.updateHitbox();
		add(cd);

		add(songname);

		FlxG.cameras.add(camCD, false);
	}

	return;
}

function onUpdate(elapsed:Float) {
	if (cd != null && songname != null && composertxt != null) {

		cd.angle += 5 * (60 * elapsed) * (Conductor.bpm / 150);

		cd.setPosition(textbox.x + textbox.width - 40, textbox.y - 18);
		songname.setPosition(textbox.x + 15, composertxt.y - songname.height - 2);
		composertxt.x = songname.x;
	}

	return;
}

function onStepHit()
{
    if(curStep == getStartStep())
    {
        if (PlayState.SONG.song.toLowerCase() == 'd-execution')
				FlxG.stage.window.title = 'Friday Night Funkin\' D-Sides: EXECUTION [Marco Antonio ft. Antinarious & RedTV53]';

        if (PlayState.startOnTime <= 0 && composertxt != null) {
            FlxTween.tween(textbox, {x: textbox.x + txt_offset}, txt_time, {ease: FlxEase.quartOut});
        }
    }

    if(curStep == (getStartStep() + endS))
        FlxTween.tween(textbox, {x: textbox.x - txt_offset}, txt_time, {ease: FlxEase.quartIn});

	return;
}

function onSongStart()
{
    composertxt = new FlxText(songname.x, songname.y + songname.height + 5, textbox.width - 35, 'BY: ' + json.composer, 20);
	composertxt.scrollFactor.set();
	composertxt.setFormat(Paths.font("rge.ttf"), 26, FlxColor.WHITE, "LEFT", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	composertxt.cameras = [camCD];

	if (composertxt.height > 100)
		composertxt.size = 18;

	add(composertxt);

	composertxt.y = textbox.y + textbox.height - composertxt.height + ((composertxt.height - 82) / 1.8);

    if(getStartStep() == 0)
    {
        if (PlayState.SONG.song.toLowerCase() == 'execution')
				WindowUtil.setTitle('Friday Night Funkin\' D-Sides: EXECUTION [Marco Antonio ft. Antinarious & RedTV53]');

        if (PlayState.startOnTime <= 0 && composertxt != null) {
            FlxTween.tween(textbox, {x: textbox.x + txt_offset}, txt_time, {ease: FlxEase.quartOut});
        }
    }

	return;
}


function getStartStep():Int {
	switch (PlayState.SONG.song.toLowerCase()) {

		case 'd-dad battle': return 128;
		case 'd-spookeez': return 64;
		case 'd-ghastly': return 32;
		case 'd-monster': return 1087;
		case 'd-try harder': return 64;
		case 'd-endless': return 16;
		case 'd-milk': return 64;
		case 'd-Execution': return 1696;

		default: return 0;
	}
}


function onGameOver() {
	for (i in [textbox, songname, cd, composertxt]) {
		if (i != null)
			i.visible = false;
	}

	return;
}

function onDestroy() {
    FlxG.stage.window.title = 'Unnamed Multiplayer Mod';
	Conductor.bpm = 102;

	return;
}