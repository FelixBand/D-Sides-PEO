import flixel.math.FlxAngle;
import funkin.input.InputEvent;

function onCreatePost()
{
    for(i in 0...4)
        modManager.setValue('transform${i}Y', -112 * i, 1);
    modManager.setValue("localrotateZ", FlxAngle.TO_RAD * 90, 1);
    modManager.setValue("reverse", (ClientPrefs.downScroll ? 1 : 0), 1);
    modManager.setValue('transformX', 100, 1);
    modManager.setValue('transformY', 440, 1);
    modManager.setValue('transformZ', -0.2, 1);
    modManager.setValue('flip', -0.075, 1);
    modManager.setValue("transform1X", -10,1);
    modManager.setValue("transform2X", 10,1);

    modManager.setValue("opponentSwap", 1);

    getFieldFromID(1).underlayAlphaMult = 0;
}

function onSpawnNotePost(note)
{
    if(note.lane == 1)
    {
        note.alpha = 0;

        if(!note.isSustainNote)
            FlxTween.tween(note, {alpha: 1}, 0.2, {startDelay: 0.425, ease: FlxEase.circIn});
    }
}