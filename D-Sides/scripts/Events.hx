import flixel.math.FlxBasePoint;
/**
 * [Events.hx]
 * Script that handles general events used across the mod, like:
 
 - Middle Camera
 - Lock On Camera
*/
var mid = false;
var defaultStageZoom;
/**
 * [onEvent()]
 * Run when an EventNote in PlayState is triggered.
 
 * @param eventName 
 * String value of the Event Note's name.
 * @param value1 
 * String value of the Event Note's value1.
 * @param value2 
 * String value of the Event Note's value2.
 
 * In this script:
 *  Used for handling the Middle Camera & Lock On Camera events
 */

function onCreate()
{
	defaultStageZoom = game.defaultCamZoom;

	return;
}

function onEvent(eventName, value1, value2) {
	switch (eventName) {
		case 'Middle Camera':
			switch (value1.toLowerCase()) {
				case 'on': mid = true;
				case 'off': mid = false;
				default: mid = !mid;
			}
			var shit = value2.split(',');
			if(shit.length < 2){
				for(i in shit.length...2)
					shit.push('0');
			}
			midCamera(shit);

		case 'Lock On Camera':
			var pos:Dynamic;

			if (value1 != '') {
				var pos_array:Array<Dynamic> = value1.split(', ');

				game.camFollow.setPosition(pos_array[0], pos_array[1]);
				FlxG.camera.snapToTarget();

				if (value2 != '') {
					game.defaultCamZoom = Std.parseFloat(value2);
					FlxG.camera.zoom = game.defaultCamZoom;
				}
				game.isCameraOnForcedPos = true;
			} else {
				game.isCameraOnForcedPos = false;
				game.defaultCamZoom = defaultStageZoom;
				game.moveCameraSection();
			}
	}

	return;
}

/**
 * [midCamera()]
 * Used for setting the camera to the middle of the two characters.
 
 * @param add 
 * Array<Float> value for adding onto the auto-determined value 
 */
function midCamera(add:Array<Float>) {
	if (mid) {
		camFollow.setPosition(gf.getMidpoint().x + (gf.cameraPosition[0] + girlfriendCameraOffset[0]), gf.getMidpoint().y + (gf.cameraPosition[1] + girlfriendCameraOffset[1]));
		game.isCameraOnForcedPos = true;
		// trace(boyfriend.getGraphicMidpoint().x + dad.getGraphicMidpoint().x);
	} else {
		game.isCameraOnForcedPos = false;
		game.moveCameraSection();
	}

	game.defaultCamZoom = defaultStageZoom;

	return;
}
