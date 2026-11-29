import tjson.TJSON;
import sys.io.File;
import sys.FileSystem;
import funkin.backend.Conductor;
import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import funkin.scripting.PluginsManager;

function loadJson() {
	var path = Paths.modFolders(StringTools.replace('data/' + PlayState.SONG.song.toLowerCase() + '/lyrics.json', ' ', '-'));

	if (!FileSystem.exists(path)) {
		return { stuff: [] };
	}

	try {
		var rawJson = File.getContent(path);
		return TJSON.parse(rawJson);
	} catch (e) {
		trace('Lyrics JSON error: ' + e);
		return { stuff: [] };
	}

	return;
}

var json = loadJson();
var data:Array<Dynamic> = [];
var textGrp:FlxSpriteGroup;
var lyricIndex:Int = 0;

var subtitlemark;
var poop;

function onCreatePost() {
	data = json.stuff;

	subtitlemark = new FlxSprite(0,0).makeGraphic(1, 1, FlxColor.BLACK);
	subtitlemark.visible = false;
	subtitlemark.alpha = 0.5;
	subtitlemark.camera = camOther;
	add(subtitlemark);

	poop = new FlxText();
	poop.setFormat(Paths.font('Pixim.ttf'), 32, FlxColor.WHITE, "CENTER", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	poop.borderSize = 2.5;
	poop.text = "";
	poop.y = game.healthBar.y + (ClientPrefs.data.downScroll ? 65 : -65);
	poop.screenCenter(0x01);
	poop.antialiasing = true;
	poop.camera = camOther;
	add(poop);

	switch(songName.toLowerCase()){
		case 'd-try harder':
			poop.font = Paths.font('Sonic Advanced 2.ttf');
			poop.size += 10;

		case 'd-execution':
			poop.font = Paths.font('nintendo-nes-font.ttf');
			poop.size -= 7;

		case 'd-accelerant':
			poop.font = Paths.font('impact.ttf');
			poop.size += 10;
	}

	return;
}

function onStepHit() {
	if (lyricIndex >= data.length) return;

	var j = data[lyricIndex];

	if (curStep == Math.round(j.timestamp)) {
		poop.text = j.lyric.split("'").join("");
		poop.color = FlxColor.fromString(j.color);
		poop.screenCenter(0x01);

		subtitlemark.scale.set(poop.width + 20, poop.size + 8);
		subtitlemark.updateHitbox();
		subtitlemark.x = (FlxG.width/2) - subtitlemark.width / 2;
		subtitlemark.y = poop.y + 2;

		subtitlemark.visible = poop.text != "";

		switch(songName.toLowerCase()){ case 'execution': subtitlemark.y -= 6; }

		lyricIndex++;
	}

	return;
}

function onGameOver()
{
	if(subtitlemark != null) subtitlemark.visible = false;
	if(poop != null) poop.visible = false;

	return;
}