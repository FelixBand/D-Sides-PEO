import funkin.data.NoteSkinHelper;
import openfl.filters.ShaderFilter;

var chud_shader = game.createRuntimeShader('colorcorrection');
var cloud_shader = game.createRuntimeShader('cloud');
var glitch = game.createRuntimeShader('glitch');
var illegaleffect = game.createRuntimeShader('illegal');
var hudGlitch = game.createRuntimeShader('glitch');

var stageshit:Int = 0;
var totalElapsed:Float = 0;

var fakebg:Array<FlxSprite> = [];
var realbg:Array<FlxSprite> = [];

var bg1;
var bg2;
var fire;
var firecolor;
var illegal1;
var illegal2;
var meat1;
var meat2;

var amycorpse;
var tailscorpse;

function onCreate() {

	bg1 = new FlxSprite(-800, -500);
	bg1.loadGraphic(Paths.image("backgrounds/exe/execution/execbg"));
	bg1.scrollFactor.set(1, 1);
	bg1.setGraphicSize(Std.int(bg1.width * 1.0));
	addBehindGF(bg1);
	fakebg.push(bg1);

	bg2 = new FlxSprite(1300, 500);
	bg2.loadGraphic(Paths.image("backgrounds/exe/execution/execspikes"));
	bg2.scrollFactor.set(1, 1);
	bg2.setGraphicSize(Std.int(bg2.width * 0.9));
	add(bg2);
	fakebg.push(bg2);

	if(!ClientPrefs.lowQuality)
	{
		meat1 = new FlxSprite(1475, -385);
		meat1.frames = Paths.getSparrowAtlas('backgrounds/exe/execution/trees');
		meat1.animation.addByPrefix('idle', 'BG1', 28, true);
		meat1.animation.play('idle');
		meat1.scale.set(0.9, 0.9);
		meat1.updateHitbox();
		addBehindGF(meat1);

		meat2 = new FlxSprite(-885, -385);
		meat2.frames = Paths.getSparrowAtlas('backgrounds/exe/execution/trees');
		meat2.animation.addByPrefix('idle', 'BG2', 28, true);
		meat2.animation.play('idle');
		meat2.scale.set(0.9, 0.9);
		meat2.updateHitbox();
		addBehindGF(meat2);

		fire = new FlxSprite(-140, -100);
		fire.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/awesome fire");
		fire.animation.addByPrefix('idle', 'awesome fire', 24, true);
		fire.animation.play('idle');
		fire.scrollFactor.set(0, 0);
		fire.setGraphicSize(Std.int(1700 * 2));
		fire.blend = 0;
		fire.alpha = 0.00001;
		add(fire);
		fakebg.push(fire);

		firecolor = new FlxSprite(-550, -300).makeGraphic(2500 / 4, 1500 / 4, 0xFF663C33);
		firecolor.scrollFactor.set(0, 0);
		firecolor.scale.set(4,4);
		firecolor.blend = 9;
		add(firecolor);
		fakebg.push(firecolor);

		illegal1 = new FlxSprite(-500,-500).makeGraphic(4980 / 4, 4020 / 4, 0xFF000000);
		illegal1.scrollFactor.set(0, 0);
		illegal1.scale.set(4,4);
		illegal1.alpha = 0.5;
		illegal1.visible = false;
		add(illegal1);
		fakebg.push(illegal1);

		illegal2 = new FlxSprite(-500,-500).makeGraphic(4980 / 4, 4020 / 4, 0xFF1500FF);
		illegal2.scrollFactor.set(0, 0);
		illegal2.scale.set(4,4);
		illegal2.blend = 9;
		illegal2.visible = false;
		add(illegal2);
		fakebg.push(illegal2);

		for(i in [firecolor, illegal1, illegal2])
			i.updateHitbox();
	}

	// REAL BG

	var sky = new FlxSprite(-901, -415);
	sky.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Sky"));
	sky.scrollFactor.set(0.1, 0.1);
	sky.setGraphicSize(Std.int(sky.width * 1.0));
	sky.shader = glitch;
	sky.visible = false;
	addBehindGF(sky);
	realbg.push(sky);

	var mountain = new FlxSprite(-752, -286);
	mountain.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Mountains"));
	mountain.scrollFactor.set(0.2, 0.2);
	mountain.setGraphicSize(Std.int(mountain.width * 1.0));
	mountain.shader = hudGlitch;
	mountain.visible = false;
	addBehindGF(mountain);
	realbg.push(mountain);

	var ocean = new FlxSprite(-659, 29);
	ocean.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Ocean");
	ocean.animation.addByPrefix('idle', 'Ocean', 24, true);
	ocean.animation.play('idle');
	ocean.scrollFactor.set(0.38, 0.38);
	ocean.setGraphicSize(Std.int(ocean.width * 1.0));
	ocean.shader = hudGlitch;
	ocean.visible = false;
	addBehindGF(ocean);
	realbg.push(ocean);

	var deathegg = new FlxSprite(-189, -419);
	deathegg.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/DeathEgg"));
	deathegg.scrollFactor.set(0.4, 0.4);
	deathegg.setGraphicSize(Std.int(deathegg.width * 1.0));
	deathegg.shader = hudGlitch;
	deathegg.visible = false;
	addBehindGF(deathegg);
	realbg.push(deathegg);

	var cloud = new FlxSprite(-461, -461);
	cloud.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Clouds");
	cloud.animation.addByPrefix('idle', 'Clouds', 24, true);
	cloud.animation.play('idle');
	cloud.scrollFactor.set(0.28, 0.28);
	cloud.setGraphicSize(Std.int(cloud.width * 1.0));
	cloud.shader = hudGlitch;
	cloud.visible = false;
	addBehindGF(cloud);
	realbg.push(cloud);

	var floor = new FlxSprite(-597, 312);
	floor.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Floor"));
	floor.scrollFactor.set(1, 1);
	floor.setGraphicSize(Std.int(floor.width * 1.0));
	floor.shader = hudGlitch;
	floor.visible = false;
	addBehindGF(floor);
	realbg.push(floor);

	var spikes = new FlxSprite(1258, 886);
	spikes.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Spikes"));
	spikes.scrollFactor.set(1, 1);
	spikes.setGraphicSize(Std.int(spikes.width * 1.0));
	spikes.shader = hudGlitch;
	spikes.visible = false;
	add(spikes);
	realbg.push(spikes);

	if(!ClientPrefs.lowQuality){
		var bushes = new FlxSprite(-674, 97);
		bushes.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Bushes");
		bushes.animation.addByPrefix('idle', 'Bushes', 24, true);
		bushes.animation.play('idle');
		bushes.scrollFactor.set(0.8, 0.8);
		bushes.setGraphicSize(Std.int(bushes.width * 1.0));
		bushes.shader = hudGlitch;
		bushes.visible = false;
		insert(game.members.indexOf(floor),bushes);
		realbg.push(bushes);

		var tube1 = new FlxSprite(-401, -467);
		tube1.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Tree1");
		tube1.animation.addByPrefix('idle', 'Tree1', 24, true);
		tube1.animation.play('idle');
		tube1.scrollFactor.set(1, 1);
		tube1.setGraphicSize(Std.int(tube1.width * 1.0));
		tube1.shader = hudGlitch;
		tube1.visible = false;
		addBehindGF(tube1);
		realbg.push(tube1);

		var tube2 = new FlxSprite(1432, -431);
		tube2.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Tree2");
		tube2.animation.addByPrefix('idle', 'Tree2', 24, true);
		tube2.animation.play('idle');
		tube2.scrollFactor.set(1, 1);
		tube2.setGraphicSize(Std.int(tube2.width * 1.0));
		tube2.shader = hudGlitch;
		tube2.visible = false;
		addBehindGF(tube2);
		realbg.push(tube2);
	}

	tailscorpse = new FlxSprite(-605, 251);
	tailscorpse.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Corpses");
	tailscorpse.animation.addByPrefix('idle', 'TailsIdle', 24, true);
	tailscorpse.animation.addByPrefix('turn', 'TailsTurn', 15, false);
	tailscorpse.animation.play('idle');
	tailscorpse.scrollFactor.set(1, 1);
	tailscorpse.setGraphicSize(Std.int(tailscorpse.width * 0.78));
	tailscorpse.shader = hudGlitch;
	tailscorpse.visible = false;
	addBehindGF(tailscorpse);
	realbg.push(tailscorpse);

	amycorpse = new FlxSprite(1425, 551);
	amycorpse.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Corpses");
	amycorpse.animation.addByPrefix('idle', 'AmyIdle', 24, true);
	amycorpse.animation.addByPrefix('turn', 'AmyTurn', 15, false);
	amycorpse.animation.play('idle');
	amycorpse.scrollFactor.set(1, 1);
	amycorpse.setGraphicSize(Std.int(amycorpse.width * 0.9));
	amycorpse.shader = hudGlitch;
	amycorpse.visible = false;
	addBehindGF(amycorpse);
	realbg.push(amycorpse);

	var orgh = new FlxSprite(0, 0);
	orgh.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/orgh"));
	orgh.scrollFactor.set(0.1, 0.1);
	orgh.setGraphicSize(Std.int(orgh.width * 1.0));
	orgh.cameras = [camHUD];
	orgh.blend = 11;
	orgh.visible = false;
	addBehindGF(orgh);
	realbg.push(orgh);

	var orgh2 = new FlxSprite(0, 0);
	orgh2.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/orgh"));
	orgh2.scrollFactor.set(0.1, 0.1);
	orgh2.setGraphicSize(Std.int(orgh2.width * 1.0));
	orgh2.cameras = [camHUD];
	orgh2.alpha = 0.7;
	orgh2.visible = false;
	addBehindGF(orgh2);
	realbg.push(orgh2);

	var cooleffect = new FlxSprite(-700, -300).makeGraphic(3680 / 4, 2920 / 4, 0xFFFF0000);
	cooleffect.scale.set(4, 4);
	cooleffect.scrollFactor.set(2, 2);
	cooleffect.blend = 0;
	cooleffect.shader = cloud_shader;
	cooleffect.visible = false;
	addBehindGF(cooleffect);
	realbg.push(cooleffect);

	var cooleffect2 = new FlxSprite(-700, -300).makeGraphic(3680 / 4, 2920 / 4, 0x5F9EA0FF);
	cooleffect2.scale.set(4, 4);
	cooleffect2.scrollFactor.set(2, 2);
	cooleffect2.blend = 9;
	cooleffect2.visible = false;
	addBehindGF(cooleffect2);
	realbg.push(cooleffect2);

	for(i in [cooleffect2, cooleffect])
			i.updateHitbox();
}

function onSongStart()
{
	new FlxTimer().start(0.4, function(tmr){
		FlxTween.tween(camGame, {zoom: defaultCamZoom}, 0.2, {ease: FlxEase.quadIn});
	});
}

function onCountdownStarted() { 
	chud_shader.setFloat('brightness', 0.0);
	chud_shader.setFloat('contrast', 1.35);
	chud_shader.setFloat('saturation', 0.40);

	chud_shader.setFloat('customred', 0.15);
	chud_shader.setFloat('customgreen', 0.05);
	chud_shader.setFloat('customblue', 0.05);

	cloud_shader.setFloat('red_amt', 0.26);
	cloud_shader.setFloat('green_amt', 0.05);
	cloud_shader.setFloat('blue_amt', 0.1);

	glitch.setFloat('GlitchAmount', 0.0001);
	hudGlitch.setFloat('GlitchAmount', 0.00005);
}

function onEvent(eventName, value1, value2) {
	switch (eventName) {
		case 'Execution Events':
			switch (value1.toLowerCase()) {
				case 'aura':
					if(ClientPrefs.lowQuality) return;

					FlxTween.tween(fire, {alpha: 1}, 30, {ease: FlxEase.quintOut});

				case 'aura loss':
					if(ClientPrefs.lowQuality) return;
				
					FlxTween.cancelTweensOf(fire);
					FlxTween.tween(fire, {alpha: 0}, 7, {ease: FlxEase.quintOut});

				case 'he transforms':
					dad.playAnim('Transform');
					dad.specialAnim = true;

					notes.forEachAlive((note) -> {
						note.reloadNote();
					});

				case 'error':
					for (i in fakebg) {
						if (i.frames != null)
							i.animation.pause();
					}

					var poop = ClientPrefs.lowQuality ? [bg1, bg2] : [bg1,bg2, meat1, meat2, boyfriend, gf];
					for (fat in poop) 
						fat.shader = illegaleffect;
					
					camHUD._filters = [new ShaderFilter(illegaleffect)];

					boyfriend.visible = false;
					gf.visible= false;

					notes.forEachAlive((note) -> {
						note.reloadNote();
					});

					dad.specialAnim = true;
				
					if(!ClientPrefs.lowQuality){
						illegal1.visible = true;
						illegal2.visible = true;
					}

				case 'real intro':
					glitch.setFloat('GlitchAmount', 4);
					dad.shader = glitch;
					camHUD._filters = [];

					var poop = ClientPrefs.lowQuality ? [bg1, bg2, boyfriend, gf] : [bg1,bg2, meat1, meat2, boyfriend, gf];
					for (fat in poop) 
						fat.shader = null;
				case 'real intro fade':
					FlxTween.num(4, 0.000001, 12, {
						onUpdate: (t) -> {
							glitch.setFloat('GlitchAmount', t.value);
						}
					});

					FlxTween.num(1.6, 0.000001, 10, {
						startDelay: 3,
						onUpdate: (t) -> {
							hudGlitch.setFloat('GlitchAmount', t.value);
						}
					});
				case 'bg':
					stageshit = 1;
					camGame._filters = [new ShaderFilter(chud_shader)];

					for (item in fakebg) 
						item.visible = false;
					
					for (item in realbg) 
						item.visible = true;

					boyfriend.visible = true;
					gf.visible= true;

					dad.x = 350;
					dad.y = 150;

					boyfriend.x = 1080;
					boyfriend.y = 450;

					gf.x = 800;
					gf.y = 290;

				case 'tails':
					tailscorpse.animation.play('turn');

				case 'amy':
					amycorpse.animation.play('turn');
			}
	}
}

function onSpawnNote(note) {
	note.reloadNote();
}

function onUpdate(elapsed) {
	totalElapsed += elapsed;
	cloud_shader.setFloat('iTime', totalElapsed);

	if(ClientPrefs.lowQuality) return;
	firecolor.alpha = fire.alpha;
}

function onDestroy() {
	FlxG.game.setFilters([]);
}