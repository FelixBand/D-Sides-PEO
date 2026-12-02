var high;
var contrast;

function onCreatePost(){
	if (ClientPrefs.data.shaders) {
		high = game.createRuntimeShader('high');

        contrast = game.createRuntimeShader('colorcorrection');
        contrast.setFloat('customred', 0.1);
		contrast.setFloat('customgreen', 0.1);
		contrast.setFloat('customblue', 0.1);
		contrast.setFloat('brightness', -0.1);
		contrast.setFloat('contrast', 1.0);
		contrast.setFloat('saturation', 1.0);

        camGame.setFilters([new ShaderFilter(contrast), new ShaderFilter(high)]);
    }

    return;
}

var blammed_lights:Bool = false;
var high_timer:Float = 0;
var high_effectiveness:Float = 0;

function onUpdate(elapsed) {
    if (ClientPrefs.data.shaders) {
        high_timer = Conductor.songPosition / 1000;

		high.setFloat('iTime', high_timer);
		high.setFloat('effectiveness', high_effectiveness);

		high_effectiveness = FlxMath.lerp(high_effectiveness, blammed_lights ? 0.1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
    }

    return;
}

function blammed_light(){
    high_effectiveness += 0.15;

    FlxTween.cancelTweensOf(contrast);
    FlxTween.num(1.56, 1, 0.3, {ease: FlxEase.linear}, function(num:Float) {
        contrast.setFloat('contrast', num);
    });

    return;
}

function onEvent(eventName, value1, value2) {
    if (eventName == 'Song Events') {
        if (value1 == 'Blammed Lights') {
            blammed_light();
			blammed_lights = !blammed_lights;
        }
    }

    return;
}