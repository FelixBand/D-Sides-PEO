import psychlua.FunkinLua;
import hxcodec.flixel.FlxVideo;
import psychlua.LuaUtils;

var cacheList:Array<String> = ['songs/miss-me/intro'];

var global:Array<{sprite:FlxSprite, video:FlxVideo}> = [];
var noCutscene = false;

function makeVideoSprite(tag:String, path:String, ?x:Float = 0.0, ?y:Float = 0.0, ?camera:FlxCamera = FlxG.camera, ?shouldLoop:Bool = false):Void
{
    var local:{sprite:FlxSprite, video:FlxVideo} =
    {
        sprite: null,

        video: null,
    };

    var sprite:FlxSprite = new FlxSprite();
    sprite.camera = camera;
    sprite.setPosition(x, y);

    game.modchartSprites[tag] = sprite;

    local.sprite = sprite;

    game.modchartSprites.set(tag, sprite);
    game.insert(game.members.indexOf(LuaUtils.getLowestCharacterGroup()), sprite);
    //game.add(sprite);

    var video:FlxVideo = new FlxVideo();

    video.alpha = 0.0;

    video.onEndReached.add(() ->
    {
        sprite.destroy();
        video.dispose();

		noCutscene = true;
		game.camGame.visible = true;
		game.camHUD.visible = true;
		game.boyfriend.alpha = 0;
		FlxTween.tween(game.boyfriend, {alpha: 1}, 2);
		var time = 10;
		var delay = 2;
		FlxTween.tween(game.camFollow, {x: getCharacterCameraPos(dad).x, y: getCharacterCameraPos(dad).y}, time,
			{
				startDelay: delay,
				ease: FlxEase.bounceInOut,
				onComplete: () -> {
					game.isCameraOnForcedPos = false;
				}
			});
		FlxTween.num(0.4625, 0.5625, time,
			{
				startDelay: delay,
				ease: FlxEase.quadInOut,
				onUpdate: (t) -> {
					game.defaultCamZoom = t.value;
					game.camGame.zoom = t.value;
				}
			});
		game.startCountdown();
    });

    local.video = video;

    video.play(Paths.video(path), shouldLoop);

    global.push(local);
}

function onUpdate(elapsed:Float):Void
{
    for (i in 0 ... global.length)
    {
        var local:{sprite:FlxSprite, video:FlxVideo} = global[i];

        if (local.video.bitmapData != null)
        {
            local.sprite.loadGraphic(local.video.bitmapData);
			local.sprite.scale.set(0.7, 0.7);
			local.sprite.screenCenter();
        }
    }
}

function onCreate()
{
	while (cacheList.length > 0.0)
    {
        var video:FlxVideo = new FlxVideo();
        video.play(Paths.video(cacheList[0]), false);
        video.stop();
        video.dispose();

        cacheList.shift();
    }

    cacheList = null;

	var bg = new FlxSprite(-1365, -640).loadGraphic(Paths.image("backgrounds/retro"));
	bg.scale.set(9.35, 9.35);
	bg.updateHitbox();
	addBehindGF(bg);
	
	noCutscene = false;
	game.skipCountdown = true;
	game.camGame.visible = false;
	game.camHUD.visible = false;
}

function onCreatePost()
	game.iconP1.flipX = !game.iconP1.flipX;

function onStepHit()
{
	switch(curStep)
	{
		case 508:
			var ogPos = [game.boyfriend.x, game.boyfriend.y];
		
			game.boyfriend.playAnim('hey', true);
			game.boyfriend.scale.set(1.75, 1.75);
			game.boyfriend.updateHitbox();
			game.boyfriend.specialAnim = true;
			
			game.boyfriend.x -= 100;
			game.boyfriend.y -= 100;
			
			new FlxTimer().start(0.85, (tmr) -> {
				game.boyfriend.scale.set(1, 1);
				game.boyfriend.updateHitbox();
				
				game.boyfriend.setPosition(ogPos[0], ogPos[1]);
			});
		case 512:
			camGame.zoom += 0.1;
			camGame.shake(0.006125, 0.5);
	}
}

function onStartCountdown()
{
	if (!noCutscene)
	{
		snapCamToPos(125, 260, true);
		makeVideoSprite('stupid', 'RETROSLALA', 0, 0, camOther, false);

		return FunkinLua.Function_Stop;
	}
}

function snapCamToPos(x:Float = 0, y:Float = 0, ?lockPosition:Bool = false)
{
    camFollow.setPosition(x, y);
    FlxG.camera.snapToTarget();
    if (lockPosition) game.isCameraOnForcedPos = true;
}

function getCharacterCameraPos(char:Character)
{
    var desiredPos = char.getMidpoint();
    if (char.isPlayer)
    {
        desiredPos.x -= 100 + (char.cameraPosition[0] - boyfriendCameraOffset[0]);
        desiredPos.y += -100 + char.cameraPosition[1] + boyfriendCameraOffset[1];
    }
    else
    {
        desiredPos.x += 150 + char.cameraPosition[0] + opponentCameraOffset[0];
        desiredPos.y += -100 + char.cameraPosition[1] + opponentCameraOffset[1];
    }
    
    return desiredPos;
}