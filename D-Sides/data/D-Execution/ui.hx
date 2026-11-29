import funkin.data.NoteSkinHelper;

import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
// import funkin.RatingInfo;
import funkin.utils.MathUtil;
import funkin.backend.Difficulty;
import flixel.math.FlxMath;
import psychlua.FunkinLua;
import backend.Difficulty;
import backend.CoolUtil;

var kadeEngineWatermark:FlxText;
var scoreText:FlxText;
var originalX:Float;
var diff = ['easy', 'normal', 'hard'];
var displacementx:Float;
var displacementy:Float;
var displacementcam:Float;
var bro:Float;
var totalElapsed:Float = 0;
var fucked_up:Bool = true;
var fucked_up_icons:Bool = true;
//var illegal:FlxSprite;
var cameraState:Int = 0;

var illegal;
var illegaltext;
var kadeEngineWatermark;
var scoreText;

var executionBG;
var executionCircle;
var executionTxt;

function onCreate()
{
	game.showRating = false;
	game.showComboNum = false;
}

function onCreatePost() {
	fucked_up = true;
	fucked_up_icons = true;

	illegal = new FlxSprite(0,0).makeGraphic(4980/4, 4020/4, FlxColor.BLUE);
	illegal.alpha = 0.001;
	illegal.blend = 9;
	illegal.scale.set(4,4);
	illegal.cameras = [camHUD];
	illegal.updateHitbox();
	//illegal.visible = false;
	add(illegal);

	if(ClientPrefs.lowQuality) return;

	illegaltext = new FlxSprite(700, 600);
	illegaltext.loadGraphic(Paths.image("backgrounds/exe/execution/illegalinstruction"));
	illegaltext.setGraphicSize(Std.int(illegaltext.width * 1.5));
	illegaltext.cameras = [camOther];
	illegaltext.antialiasing = false;
	illegaltext.alpha = 0.001;
	illegaltext.blend = 0;
	//illegaltext.visible = false;
	add(illegaltext);

	game.skipCountdown = true;

	game.cameraSpeed = 1;
	game.camZoomingDecay = 2;

	var poop = [scoreTxt];
	if(ClientPrefs.timeBarType != 'Disabled'){
		poop.push(timeTxt);
		poop.push(timeBar);
	}
	for (m in poop)
		m.visible = false;

	healthBar.setColors(FlxColor.fromRGB(255, 0, 0), FlxColor.fromRGB(101, 255, 49));

	kadeEngineWatermark = new FlxText(4, healthBar.y
		+ 60, 0,
		PlayState.SONG.song
		+ " - "
		+ CoolUtil.capitalize(Difficulty.getString())
		+ " | KE 1.5.4", 16);
	kadeEngineWatermark.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, "RIGHT", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	kadeEngineWatermark.cameras = [camHUD];
	kadeEngineWatermark.scrollFactor.set();
	add(kadeEngineWatermark);

	if (ClientPrefs.downScroll)
		kadeEngineWatermark.y = FlxG.height * 0.9 + 45;

	scoreText = new FlxText(FlxG.width / 2 - 235, healthBar.y + 50, 0, "ola", 20);
	scoreText.screenCenter(0x01);
	originalX = scoreText.x;
	scoreText.scrollFactor.set();
	scoreText.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, "CENTER", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	scoreText.cameras = [camHUD];
	add(scoreText);

	game.addCharacterToList('mobian_bf', 0);
	game.addCharacterToList('LordX', 1);
	game.addCharacterToList('mobian_gf', 2);

	if(ClientPrefs.lowQuality) return;

	executionBG = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	executionBG.cameras = [camOther];
	add(executionBG);

	executionCircle = new FlxSprite(1280, 0).loadGraphic(Paths.image('UI/game/exe/CircleExecution'));
	executionCircle.cameras = [camOther];
	add(executionCircle);

	executionTxt = new FlxSprite(-1280, 0).loadGraphic(Paths.image('UI/game/exe/TextExectution'));
	executionTxt.cameras = [camOther];
	add(executionTxt);
}

function onSongStart()
{
	FlxTween.tween(executionCircle, {x: 0}, 1);
	FlxTween.tween(executionTxt, {x: 0}, 1);
}

function onDestroy() {
	ClientPrefs.load();
}

function onSpawnNotePost(note) {
	if (!fucked_up)
		return;

	note.alpha = 1;
}

function onEvent(eventName, value1, value2) {
	if (eventName == 'Change Character') {
		healthBar.setColors(FlxColor.fromRGB(255, 0, 0), FlxColor.fromRGB(101, 255, 49));
	}

	switch (eventName) {
		case 'Execution Events':
			switch (value1.toLowerCase()) {
				case 'aura':
					cameraState = 2;
					bro = 4;
					game.defaultCamZoom= 0.55;

				case 'aura loss':
					cameraState= 0;
					bro = 0;

				case 'bg':
					for (m in [timeBar, timeTxt, scoreTxt])
						m.visible = true;

					game.health = 1;
					healthBar.setColors(dad.healthColour, boyfriend.healthColour);

					game.cameraSpeed = 1.2;
					game.camZoomingDecay = 1.2;

					game.showRating = true;
					game.showComboNum = true;

					kadeEngineWatermark.visible = false;
					scoreText.visible = false;
				
					//resetHUD();

				case 'lord x transforms':
					bro = 5;
					cameraState = 2;
					game.defaultCamZoom= 0.66;
					game.cameraSpeed = 1.4;

					game.moveCamera(true);
				case 'error':
					for(i in [dad, gf, boyfriend])
					{
						i.skipDance = true;
					}
					//snapCamToPos(326, 375, true);

					illegal.alpha = 1;
					if(!ClientPrefs.lowQuality)
						illegaltext.alpha = 1;
					
				case 'real intro':
					fucked_up_icons = false;
					bro = 2;
					cameraState = 2;
	
					illegal.color = FlxColor.BLACK;
					if(!ClientPrefs.lowQuality)
						illegaltext.visible = false;

					camOther._fxFadeAlpha = 1;

				case 'real intro fade':
					game.defaultCamZoom= 2.4;
					FlxTween.tween(game,{defaultCamZoom:0.6}, 12.5, {ease:FlxEase.quadOut});

					FlxTween.color(illegal, 8, illegal.color, FlxColor.BLUE);
					FlxTween.tween(illegal, {alpha:0}, 16, {ease:FlxEase.quintInOut});

					new FlxTimer().start(0.2, function(tmr){
						camOther._fxFadeAlpha = 0;
					});
				case 'real start':
					FlxTween.cancelTweensOf(game);
					bro = 1;
					cameraState = 1;

				case 'epic thing':
					cameraState = 2;
					game.defaultCamZoom = 0.6;
					FlxTween.tween(game,{defaultCamZoom:0.57}, 5, {ease:FlxEase.quadInOut});
					bro = 3;

				case 'end':
					camHUD.fade(FlxColor.BLACK, 5);
			}
	}
}

var iconScale:Float = 1;

function onUpdatePost(elapsed) {
	if (!fucked_up){		
		return;
	}

	if(fucked_up_icons){
		for (icon in [iconP1, iconP2]) {
			icon.setGraphicSize(Std.int(FlxMath.lerp(150, icon.width, 0.50)));
			icon.updateHitbox();
		}
	}

	if (scoreText != null) {
		scoreText.text = calcR(songScore, songMisses);
		scoreText.screenCenter(0x01);
	}

	totalElapsed += elapsed * -1;

	var displacementx = ((2.5 * Math.sin(totalElapsed * 0.45)) + (FlxG.random.float(-5, 5) * 0.07))*(elapsed*60);
	var displacementy = ((2.5 * Math.sin(totalElapsed * 0.25)) + (FlxG.random.float(-5, 5) * 0.07))*(elapsed*60);
	var displacementcam = (0.4 * Math.sin(totalElapsed * 0.55))*(elapsed*60);

	switch (bro) {
		case 0:
			//nothing ever happens
			game.isCameraOnForcedPos = false;
		
		case 1:
			//real part
			camGame.scroll.x = camGame.scroll.x + displacementx;
			camGame.scroll.y = camGame.scroll.y - displacementy;
			camGame.angle = displacementcam;
			game.isCameraOnForcedPos = false;

		case 2:
			//real part intro
			game.isCameraOnForcedPos = true;
    		camFollow.x = 830;
    		camFollow.y = 475;
		
		case 3:
			//real part ending
			camGame.scroll.x = camGame.scroll.x + displacementx*0.1;
			camGame.scroll.y = camGame.scroll.y - displacementy*0.1;
			camGame.angle = displacementcam;
			game.isCameraOnForcedPos = true;
			camFollow.x = 830;
    		camFollow.y = 475;

		case 4:
			//aura
			game.isCameraOnForcedPos = true;
    		camFollow.x = 626;
    		camFollow.y = 375;

		case 5:
			//pibby
			game.isCameraOnForcedPos = true;
    		camFollow.x = 326;
    		camFollow.y = 375;

	}
}

var cam_focussing_on:String = '';

function onMoveCamera(focus) {
	switch (cameraState) {
		case 0:
			game.defaultCamZoom = focus == 'dad' ? 0.6 : 0.75;
		case 1:
			game.defaultCamZoom = focus == 'dad' ? 0.58 : 0.65;
		default:
	}
}

function onStepHit()
{
	switch(curStep)
	{
		case 16:
			for (item in [executionBG, executionCircle, executionTxt])
			FlxTween.tween(item, {alpha: 0}, 1.25);
	}
}

function onBeatHit() {
	if (!fucked_up)
		return;

	for (icon in [iconP1, iconP2]) {
		icon.setGraphicSize(Std.int(icon.width + 30));
		icon.updateHitbox();
	}
}

function weirdLetterRating(misses, bads, shits, goods) {
	var ranking:String = '';

	// THIS CODE IS DIRECTLY COPIED FROM KADE ENGINE -- PLEASE DONT KILL ME FOR THIS STAIRCASE
	// Signed, Campbell

	if (misses == 0 && bads == 0 && shits == 0 && goods == 0) // Marvelous (SICK) Full Combo
		ranking = "(MFC)";
	else if (misses == 0 && bads == 0 && shits == 0 && goods >= 1) // Good Full Combo (Nothing but Goods & Sicks)
		ranking = "(GFC)";
	else if (misses == 0) // Regular FC
		ranking = "(FC)";
	else if (misses < 10) // Single Digit Combo Breaks
		ranking = "(SDCB)";
	else
		ranking = "(Clear)";

	ranking += ' ';

	if (songScore == 0)
		ranking = '';

	return ranking;
}

function otherLetterRating(acc) {
	// this staircase is also ripped right from kade engine. There's GOTTA be a better way to do this but for the soul of kade engine ill leave it like this :P
	// Signed, Campbell
	var rating = 'N/A';

	if (acc >= 99.9935)
		rating = 'AAAAA'
	else if (acc >= 99.97)
		rating = 'AAAA';
	else if (acc >= 99.7)
		rating = 'AAA';
	else if (acc >= 93)
		rating = 'AA';
	else if (acc >= 85)
		rating = 'A';
	else if (acc >= 70)
		rating = 'B';
	else if (acc >= 60)
		rating = 'C';
	else if (acc < 60 && acc > 0)
		rating = 'D';
	else if (acc == 0)
		rating = 'N/A';

	return rating;
}

var rating = 'N/A';

var bads;
var shits;
var goods;

function calcR(score, misses) {
	var acc = floorDecimal(ratingPercent * 100, 2);
	var rating = otherLetterRating(acc);

	return "Score: " + score + " | Combo Breaks: " + misses + " | Accuracy: " + acc + " %" + " | " + weirdLetterRating(songMisses, bads, shits, goods) + rating;
}

function floorDecimal(value:Float, decimals:Int):Float
{
    var mult:Float = Math.pow(10, decimals);
    return Math.floor(value * mult) / mult;
}