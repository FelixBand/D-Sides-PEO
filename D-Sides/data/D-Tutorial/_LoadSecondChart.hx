import backend.Difficulty;
import backend.Song;
import states.MainMenuState;
import states.editors.ChartingState;
import Reflect;
import tjson.TJSON;

// Configurations for the script
var settings:Dynamic = {
    chartPostfix: '-second', // Chart postfix used for determining which chart to use (e.g: "bopeebo-second.json")
    multipleDifficulties: false, // If you support multiple difficulties for the second chart, enable this. The files would look like "bopeebo-hard-second.json". Will override to no difficulty if the file can't be found
    player: {
        noteType: 'GF' // Which notetype should the second chart use for player notes? If it's not already running, this will also run the notetype's script if it exists
    },
    opponent: {
        noteType: 'GF' // Which notetype should the second chart use for opponent notes? If it's not already running, this will also run the notetype's script if it exists
    },
    fixSustains: false // ONLY FOR 1.0+: Tries to fix sustain lengths if the second chart is a Legacy chart (0.7.3 and below). May be a little broken if bpm changes are present as that is a legacy psych issue
}

function onStartCountdown() {
    var chartPath:String = game.songName + (settings.multipleDifficulties ? Difficulty.getFilePath() : '') + settings.chartPostfix;
    if (settings.multipleDifficulties && !FileSystem.exists(Paths.json(Paths.formatToSongPath(game.songName) + '/' + Paths.formatToSongPath(chartPath)))) {
        // difficulty-specific chart doesn't exist! use normal one
        chartPath = game.songName + settings.chartPostfix;
    }
    generateChart(chartPath, game.songName, settings.fixSustains);
}

// ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ //

// don't touch the rest unless you know what you're doing, thanks :3
var legacyPsych:Bool = MainMenuState.psychEngineVersion < '1.0';
var noteTypes:Array<String> = [];
function generateChart(json:String, folder:String, ?fixSustains:Bool) {
    fixSustains ??= false;

    var filePath:String = Paths.getPath('data/' + Paths.formatToSongPath(folder) + '/' + Paths.formatToSongPath(json) + '.json', 'text', null, true);
    if (!FileSystem.exists(filePath)) {
        // file doesn't exist!
        debugPrint(this.origin + ': File "' + filePath + '" could not be found!', 0xFFFF0000);
        return;
    }

    var newChart:Dynamic = TJSON.parse(File.getContent(filePath));
    var oldFormat:Bool = false;
    var wasOld:Bool = false;
    // old format check
    if (Type.typeof(newChart.song) == Type.resolveEnum('ValueType').TObject) {
        oldFormat = true;
        // convert chart to 1.0 if psych version is 1.0
        // this also fixes the sustain lengths if you enable the fixSustains argument
        // do note it may be broken if there were bpm changes as pre-1.0 versions did not account for bpm changes when handling sustains
        if (!legacyPsych) {
            newChart = Song.parseJSON(File.getContent(filePath), Paths.formatToSongPath(json));
            oldFormat = false;
            wasOld = true;
        }
        else {
            newChart = newChart.song;
        }
    }

    var newUnspawnNotes:Array<Note> = [];
    var oldNote:Note = null;
    var daBpm:Float = newChart.bpm;
    for (section in newChart.notes) {
        if (!wasOld && section.changeBPM != null && section.changeBPM && section.bpm != null && daBpm != section.bpm) daBpm = section.bpm;

        for (i in 0...section.sectionNotes.length) {
            var songNotes:Array<Dynamic> = section.sectionNotes[i];
            var spawnTime:Float = songNotes[0];
            var noteColumn:Int = Std.int(songNotes[1] % 4);
            var holdLength:Float = songNotes[2];
            if (wasOld && fixSustains) {
                holdLength += 60 / daBpm * 1000 / 4;
            }
            /*
            var noteType:Dynamic = songNotes[3];
            if (!Std.isOfType(noteType, String)) {
                if (legacyPsych) noteType = ChartingState.noteTypeList[songNotes[3]];
                else noteType = Note.defaultNoteTypes[songNotes[3]];
            }
            */
            if (Math.isNaN(holdLength)) holdLength = 0.0;

            var gottaHitNote:Bool;
            if (oldFormat && songNotes[1] > 3) {
                gottaHitNote = !section.mustHitSection;
            }
            else if (!oldFormat) {
                gottaHitNote = songNotes[1] < 4;
            }

            if (i != 0) {
                // CLEAR ANY POSSIBLE GHOST NOTES
                for (evilNote in newUnspawnNotes) {
                    var noteType:String = gottaHitNote ? settings.player.noteType : settings.opponent.noteType;
                    var matches:Bool = (noteColumn == evilNote.noteData && gottaHitNote == evilNote.mustPress && evilNote.noteType == noteType);
                    if (matches && Math.abs(spawnTime - evilNote.strumTime) < 0.0000001) {
                        if (evilNote.tail.length > 0) {
                            for (tail in evilNote.tail) {
                                tail.destroy();
                                newUnspawnNotes.remove(tail);
                            }
                        }
                        evilNote.destroy();
                        newUnspawnNotes.remove(evilNote);
                    }
                }
            }

            var swagNote:Note = new Note(spawnTime, noteColumn, oldNote);
            var isAlt: Bool = section.altAnim && !gottaHitNote;
            swagNote.gfNote = (section.gfSection && gottaHitNote == section.mustHitSection);
            swagNote.animSuffix = isAlt ? "-alt" : "";
            swagNote.mustPress = gottaHitNote;
            swagNote.sustainLength = holdLength;
            swagNote.noteType = gottaHitNote ? settings.player.noteType : settings.opponent.noteType;
            swagNote.scrollFactor.set();
            swagNote.multSpeed = newChart.speed / game.songSpeed;
            newUnspawnNotes.push(swagNote);

            var curStepCrochet:Float = 60 / daBpm * 1000 / 4.0;
            // floors if legacy psych, otherwise rounds
            var compatibleSus:Int = legacyPsych ? Math.floor(swagNote.sustainLength / curStepCrochet) : Math.round(swagNote.sustainLength / curStepCrochet);
            if (compatibleSus > 0) {
                if (legacyPsych) compatibleSus += 1;
                for (susNote in 0...compatibleSus) {
                    oldNote = newUnspawnNotes[Std.int(newUnspawnNotes.length - 1)];

                    var sustainNote:Note = new Note(spawnTime + (curStepCrochet * susNote), noteColumn, oldNote, true);
                    if (legacyPsych) {
                        sustainNote.multSpeed = newChart.speed / game.songSpeed;
                        if (PlayState.isPixelStage) {
                            sustainNote.scale.y = 6;
                            sustainNote.updateHitbox();
                        }
                    }
                    sustainNote.animSuffix = swagNote.animSuffix;
                    sustainNote.mustPress = swagNote.mustPress;
                    sustainNote.gfNote = swagNote.gfNote;
                    sustainNote.noteType = swagNote.noteType;
                    sustainNote.scrollFactor.set();
                    sustainNote.parent = swagNote;
                    
                    newUnspawnNotes.push(sustainNote);
                    swagNote.tail.push(sustainNote);

                    sustainNote.correctionOffset = swagNote.height / 2;
                    if (oldNote.isSustainNote) {
                        // for some reason it scales sustains twice on legacy so i have to recreate the scaling
                        // someone PLEASE help me figure out why this happens because i'm genuinely losing my mind over this
                        // pixel sustain scaling might still be broken on legacy with this???? idfk???
                        if (legacyPsych) {
                            oldNote.scale.y = 1;
                            oldNote.updateHitbox();
                            oldNote.scale.y *= curStepCrochet / 100 * 1.05;
                            oldNote.scale.y *= newChart.speed;
                        }
                        if (!PlayState.isPixelStage) {
                            oldNote.scale.y *= Note.SUSTAIN_SIZE / oldNote.frameHeight;
                            oldNote.scale.y /= game.playbackRate;
                            oldNote.resizeByRatio(curStepCrochet / Conductor.stepCrochet);
                        }
                        else {
                            if (legacyPsych) {
                                oldNote.scale.y *= 1.19;
                                oldNote.scale.y *= 6 / (oldNote.height / 6);
                            }
                            oldNote.scale.y /= game.playbackRate;
                            oldNote.resizeByRatio(curStepCrochet / Conductor.stepCrochet);
                        }
                    }
                    if (!PlayState.isPixelStage && ClientPrefs.data.downScroll) sustainNote.correctionOffset = 0;

                    if (sustainNote.mustPress) {
                        sustainNote.x += FlxG.width / 2; // general offset
                    }
                    else if (ClientPrefs.data.middleScroll) {
                        sustainNote.x += 310;
                        if (noteColumn > 1) { //Up and Right
                            sustainNote.x += FlxG.width / 2 + 25;
                        }
                    }
                }
            }

            // change sustain's multSpeed after the loop so that the scale is properly applied
            // (unless you're legacy psych)
            if (!legacyPsych && newChart.speed != game.songSpeed && swagNote.tail.length > 0) {
                for (susNote in swagNote.tail) {
                    susNote.multSpeed = newChart.speed / game.songSpeed;
                }
            }

            if (swagNote.mustPress) {
                swagNote.x += FlxG.width / 2; // general offset
            }
            else if(ClientPrefs.data.middleScroll) {
                swagNote.x += 310;
                if(noteColumn > 1) { //Up and Right
                    swagNote.x += FlxG.width / 2 + 25;
                }
            }

            oldNote = swagNote;
        }
    }

    game.unspawnNotes = game.unspawnNotes.concat(newUnspawnNotes);
    game.unspawnNotes.sort(PlayState.sortByTime);

    // manually start scripts as by the time this script runs, we can't use psych's variable anymore
    // check if the functions exist in case lua or hscript is disabled
    if (Reflect.field(game, 'startLuasNamed') != null) {
        game.startLuasNamed('custom_notetypes/' + settings.player.noteType + '.lua');
        if (settings.opponent.noteType != settings.player.noteType) game.startLuasNamed('custom_notetypes/' + settings.opponent.noteType + '.lua');
    }
    if (Reflect.field(game, 'startHScriptsNamed') != null) {
        game.startHScriptsNamed('custom_notetypes/' + settings.player.noteType + '.hx');
        if (settings.opponent.noteType != settings.player.noteType) game.startHScriptsNamed('custom_notetypes/' + settings.opponent.noteType + '.hx');
    }
}

// Signed by Baldiplier