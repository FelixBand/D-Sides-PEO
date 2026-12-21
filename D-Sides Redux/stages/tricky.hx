import online.GameClient;

var redG = new FlxSprite();
var redB = new FlxSprite();
var notePalette = new shaders.RGBPalette();

function onCreatePost() {
    if (ClientPrefs.data.shaders) {
        notePalette.g = 0xFF00FF00;
        notePalette.b = 0xFF0000FF;

        redG.color = 0xFF00FF00;

        redB.color = 0xFF0000FF;

        for (item in [game.getLuaObject("sky"), game.getLuaObject("fog1"), game.getLuaObject("rusa"), game.getLuaObject("palo"), game.getLuaObject("ferris"), game.getLuaObject("floor"), game.getLuaObject("hotdog"), game.getLuaObject("fog2"), game.getLuaObject("cor1"), game.getLuaObject("cor2")]) {
			item.shader = notePalette.shader;
		}

        game.gf.shader = notePalette.shader;
		if (GameClient.isConnected()){
			var dadBot = true;
			var bfBot = true;
			for (player in game.characters){
				if (player.bfSide != true){
					bfBot = false;
					player.shader = notePalette.shader;
				} else {
					dadBot = false;
                    player.shader = notePalette.shader;
				}
			}
			if (dadBot) game.dad.shader = notePalette.shader;
			if (bfBot) game.boyfriend.shader = notePalette.shader;
		}else{
			game.dad.shader = notePalette.shader;
			game.boyfriend.shader = notePalette.shader;
		}
    }

    return;
}

function onUpdate(elapsed) {
    game.getLuaObject("fog1").x = FlxMath.lerp(game.getLuaObject("fog1").x, game.getLuaObject("fog1").x - 21, FlxMath.bound(elapsed * 9, 0, 1));

    if (ClientPrefs.data.shaders) {
        notePalette.g = redG.color;
		notePalette.b = redB.color;
    }

    return;
}

var isRed = true;
var gTween;
var bTween;
var aTween;

function opponentNoteHit(note) {
    if (note.noteType == 'Alt Animation') {
        if (!note.isSustainNote) {
			if (gTween != null)
				gTween.cancel();
			if (bTween != null)
				bTween.cancel();
			if (aTween != null)
				aTween.cancel();

			isRed = true;
			game.getLuaObject("critica").alpha = 1;
			game.getLuaObject("critica").animation.play(FlxG.random.int(1, 4), true);

			var f = FlxG.random.int(-3, 3);
			for (i in [camGame, camHUD]) {
				i.shake(0.015, 0.005);
				i.zoom += 0.02;

				FlxTween.cancelTweensOf(i);
				FlxTween.tween(i, {angle: f}, 0.125, {ease: FlxEase.quartOut});
			}

			if (ClientPrefs.data.shaders) {
				redG.color = 0xFFfc6161;
				redB.color = 0xFFfc6161;
			}
		}
    }else{
        if (isRed) {
			isRed = false;

			for (i in [camGame, camHUD]) {
				FlxTween.cancelTweensOf(i);
				FlxTween.tween(i, {angle: 0}, 0.5, {ease: FlxEase.quartOut});
			}
			if (ClientPrefs.data.shaders) {
				gTween = FlxTween.color(redG, 0.4, redG.color, 0xFF00FF00);
				bTween = FlxTween.color(redB, 0.4, redB.color, 0xFF0000FF);
			}
			aTween = FlxTween.tween(game.getLuaObject("critica"), {alpha: 0}, 0.4);
		}
    }

    return;
}