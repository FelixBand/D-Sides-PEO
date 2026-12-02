var extraBopping = false;

function triggerFGGrunt(dir:String)
{
    var grunt = dir == 'left' ? game.getLuaObject("fgGrunt1") : game.getLuaObject("fgGrunt2");
    var enemy = dir == 'left' ? game.getLuaObject("sanford") : game.getLuaObject("gf2");
    var enemyAnim = dir == 'left' ? 'sanford' : 'gf';

    grunt.playAnim('enter-' + dir, true);
    grunt.alpha = 1;

    new FlxTimer().start(1, ()->{
        extraBopping = false;
        enemy.playAnim(enemyAnim + 'gun', true);
        grunt.playAnim('die-' + dir, true);

        new FlxTimer().start(0.3, ()->{
            extraBopping = true;
        });
    });

    return;
}

function onStepHit() {
    if (curStep == 528) {
        FlxTween.tween(camHUD, {alpha: 0.4}, 2);

        game.isCameraOnForcedPos = true;
        camFollow.setPosition(game.gf.getMidpoint().x + (game.gf.cameraPosition[0] + girlfriendCameraOffset[0]), game.gf.getMidpoint().y + (game.gf.cameraPosition[1] + girlfriendCameraOffset[1]));

        game.boyfriend.playAnim('scene', true);
        game.boyfriend.specialAnim = true;

        game.gf.playAnim('scene', true);
        game.gf.specialAnim = true;
        game.gf.idleSuffix = '-tricky';
        game.gf.recalculateDanceIdle();
    }

    return;
}

var canMoveLeft = true;
var canMoveRight = true;

function onEvent(name, v1, v2) {
    if(name == 'Song Events'){
        switch(v1){
            case 'end':
                for(i in [game.getLuaObject("agent1"), game.getLuaObject("scrap")]){
                    i.playAnim('braaap', true);
                    i.alpha = 1;
                }

                canMoveLeft = canMoveRight = false;

                game.boyfriend.playAnim('end', true);
                game.boyfriend.specialAnim = true;
                game.boyfriend.skipDance = true;

                game.dad.skipDance = true;
                new FlxTimer().start(0.5, ()->{
                    game.dad.playAnim('End', true);
                    game.dad.specialAnim = true;

                    game.getLuaObject("jeebus").playAnim('braaap', true);
                    game.getLuaObject("jeebus").alpha = 1;
                });
            case 'screen':
                for(i in [game.getLuaObject("screen1"), game.getLuaObject("screen2")])
                    i.playAnim(v2, true);
            case 'tricky die':
                game.getLuaObject("girl").playAnim('dieTRICK-2', true);
                game.getLuaObject("girl").alpha = 1;
                game.getLuaObject("girl").specialAnim = true;

                if(!ClientPrefs.data.lowQuality){
                    game.getLuaObject("sanford").playAnim('entrance', true);
                    game.getLuaObject("sanford").alpha = 1;

                    new FlxTimer().start(2.6, ()->{
                        game.getLuaObject("gf2").alpha = 1;

                        extraBopping = true;
                    });
                }

            case 'gf die':
                game.getLuaObject("girl").specialAnim = true;
                game.getLuaObject("girl").playAnim('dieGF', true);
                game.getLuaObject("girl").alpha = 1;
        }
    }

    return;
}

var colors = [
    FlxColor.RED,
    FlxColor.GREEN,
    FlxColor.BLUE,
    FlxColor.PURPLE,
    FlxColor.ORANGE
];

var lights = [game.getLuaObject("l1"), game.getLuaObject("l2"), game.getLuaObject("l3"), game.getLuaObject("l4"), game.getLuaObject("l5"), game.getLuaObject("l6"), game.getLuaObject("l7"), game.getLuaObject("l8")];

function onSectionHit()
{
    var poop = [];
    for(i in 0...4){
        poop.push(FlxG.random.int(0, 7), [poop]);
        // trace(i)
    }

    var prevColors = [];
    for(i in poop){
        var col = FlxG.random.int(0, 4, prevColors);
        prevColors.push(col);

        lights[i].color = colors[col];
        lights[i].alpha = 1;
        FlxTween.tween(lights[i], {alpha: 0}, 1);
    }

    return;
}

function onBeatHit(){
    if(extraBopping){
        game.getLuaObject("sanford").playAnim('idle-sanford', true);

        if (curBeat % 2 == 0) {
            game.getLuaObject("gf2").playAnim('danceLeft-gf', true);
        }else{
            game.getLuaObject("gf2").playAnim('danceRight-gf', true);
        }

        if(FlxG.random.bool(20)){
            var choice = ['left', 'right'][FlxG.random.int(0, 1)];
            var can = (choice == 1 ? canMoveLeft : canMoveRight);

            if(can){
                can = false;
                triggerFGGrunt(choice);
            }
        }
    }

    switch (curBeat) {
        case 164:
            for (i in [game.getLuaObject("lightTricky1"),game.getLuaObject("lightTricky2")]){
                i.angle = -10;
                FlxTween.tween(i, {alpha: 1}, 1 - (FlxG.random.float(0, 5)*0.2), {type: 4, ease: FlxEase.cubeInOut});
                FlxTween.tween(i, {angle: 10}, 2.8 - (FlxG.random.float(0, 5)*0.2), {type: 4, ease: FlxEase.quartInOut});
            }
		case 236:
            FlxTween.cancelTweensOf(game.getLuaObject("lightTricky1"));
            FlxTween.cancelTweensOf(game.getLuaObject("lightTricky2"));

            for (i in [game.getLuaObject("lightTricky1"),game.getLuaObject("lightTricky2")])
                FlxTween.tween(i, {alpha: 0}, 2, {ease: FlxEase.cubeInOut});

            FlxTween.tween(game.getLuaObject("redTricky"), {alpha: 1}, 4, {type: 4});

    }

    return;
}