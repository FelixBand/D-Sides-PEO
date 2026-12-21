import tjson.TJSON;
import flixel.text.FlxText.FlxTextBorderStyle;

var lyrics = TJSON.parse(Paths.getTextFromFile('data/' + songName + '/lyrics.json'));

var lyrics2;

function onCreatePost() {
    lyrics2 = new FlxText(0, 560, FlxG.width, '');
    lyrics2.cameras = [camOther];
    lyrics2.setFormat(Paths.font('Pixim.ttf'), 32, FlxColor.WHITE, 'center', FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    lyrics2.borderSize = 2.5;
    add(lyrics2);

    if (PlayState.SONG.song == 'Accelerant') {
        lyrics2.font = Paths.font('Impact.ttf');
    }
}

function onStepHit() {
    if (lyrics.stuff != null) { 
        for (i in 0...lyrics.stuff.length) {
            if (curStep == lyrics.stuff[i].timestamp) {
                lyrics2.text = lyrics.stuff[i].lyric;
                lyrics2.color = FlxColor.fromString(lyrics.stuff[i].color);
            }
        }
    }
}