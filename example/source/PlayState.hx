package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.util.FlxColor;

class PlayState extends FlxState
{
	var swagInformations = [
        {
            text: 'Game',
            onClick: [exit_game, apply_fullScreen],
            namesList: ['FullScreen','Leave Game']
        },
        {
            text: 'Audio',
            onClick: [up_audio, down_audio, pause_music],
            namesList: ["+ Volume", "- Volume", "Pause/UnPause"]
        }
    ];

	var bar:UIBar;

	override public function create()
	{
		if(FlxG.sound.music==null) FlxG.sound.playMusic('assets/music/coolMusic.ogg',0.8,true);

		bar = new UIBar(swagInformations, FlxColor.PURPLE);
		add(bar);

		super.create();
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);

		if(FlxG.keys.justPressed.O) bar.addOption({text: 'Coiso', onClick: [hipotenusa, raizQuadrada], namesList: ["Hipotenusa",'raiz quadrada']});
		if(FlxG.keys.justPressed.I) bar.removeOption(1);
	}

	function exit_game() #if desktop Sys.exit(1); #end
	function apply_fullScreen() FlxG.fullscreen = !FlxG.fullscreen;
	function up_audio() FlxG.sound.volume += 0.1;
	function down_audio() FlxG.sound.volume -= 0.1;
	function pause_music() FlxG.sound.music.playing ? FlxG.sound.music.pause() : FlxG.sound.music.resume();
	function hipotenusa() {trace(2^2 + 4^2);}
	function raizQuadrada() {trace('raiz quadrada de 9 = 3');}
}
