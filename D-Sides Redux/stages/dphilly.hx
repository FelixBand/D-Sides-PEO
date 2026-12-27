import online.GameClient;
import flixel.math.FlxAngle;

function setDadShaderPreset(char){
	if (ClientPrefs.data.shaders) {
		var papa = game.createRuntimeShader('drop');
        papa.setFloat('ang', FlxAngle.asRadians(135));
        papa.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        papa.setFloat('dist', 15);
		papa.setFloat('thr', 0.1);
		papa.setFloat('str', 1);
        char.shader = papa;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
	}

	char.color = 0xffb5ade9;

	return;
}

function setBfShaderPreset(char){
	if (ClientPrefs.data.shaders) {
		var polo = game.createRuntimeShader('drop');
        polo.setFloat('ang', FlxAngle.asRadians(135));
        polo.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        polo.setFloat('dist', 15);
		polo.setFloat('thr', 0.1);
		polo.setFloat('str', 1);
        char.shader = polo;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
	}

	char.color = 0xffb5ade9;

	return;
}

function setGfShaderPreset(char){
    if (ClientPrefs.data.shaders) {
        var pola = game.createRuntimeShader('drop');
        pola.setFloat('ang', FlxAngle.asRadians(90));
        pola.setFloatArray('dropColor', [0.43, 0.45, 0.34]);
        pola.setFloat('dist', 15);
		pola.setFloat('thr', 0.1);
		pola.setFloat('str', 1);
        char.shader = pola;
        char.animation.callback = () -> {
            char.shader.setFloatArray('uFrameBounds', [char.frame.uv.x, char.frame.uv.y, char.frame.uv.width, char.frame.uv.height]);
            char.shader.setFloat('angOffset', FlxAngle.asRadians(char.frame.angle));
        }
    }

    char.color = 0xff7266c1;

    return;
}

function onCreatePost() {
	if (PlayState.SONG.song == 'Blammed'){
		setGfShaderPreset(game.gf);
		if (GameClient.isConnected()){
			var dadBot = true;
			var bfBot = true;
			for (player in game.characters){
				if (player.bfSide != true){
					bfBot = false;
					setBfShaderPreset(player);
				} else {
					dadBot = false;
					setDadShaderPreset(player);
				}
			}
			if (dadBot) setDadShaderPreset(game.dad);
			if (bfBot) setBfShaderPreset(game.boyfriend);
		}else{
			setDadShaderPreset(game.dad);
			setBfShaderPreset(game.boyfriend);
		}

		for (i in [game.getLuaObject("who"), game.getLuaObject("alu"), game.getLuaObject("nen"), game.getLuaObject("dar")]) {
			if (ClientPrefs.data.shaders) {
				var back = game.createRuntimeShader('drop');
				back.setFloat('ang', FlxAngle.asRadians(90));
				back.setFloatArray('dropColor', [0.56, 0.37, 0.37]);
				back.setFloat('dist', 22);
				back.setFloat('thr', 0.1);
				back.setFloat('str', 1);
				i.shader = back;
				i.animation.callback = () -> {
					i.shader.setFloatArray('uFrameBounds', [i.frame.uv.x, i.frame.uv.y, i.frame.uv.width, i.frame.uv.height]);
					i.shader.setFloat('angOffset', FlxAngle.asRadians(i.frame.angle));
				}
			}

			i.color = 0xff7266c1;
		}
	}

	

	return;
}