import flixel.util.FlxColor;
import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;
import funkinIE.game.objects.visualizer.PolygonSpectogram;

class TitleState extends ScriptState {
	var logo:FunkinSprite;
	var titleText:FunkinSprite;
	var acceptOption:Bool = false;

	var bg:FlxBackdrop;
	var dance:FunkinSprite;
	var bgDoodles:FunkinSprite;

	var viz:PolygonSpectogram;

	public function new() {
		super();
	}

	override public function create() {
		super.create();

		if (SaveData.data.flashingLights)
			FlxG.camera.flash(FlxColor.WHITE, 2);

		MasterAudio.playMusic(Paths.music('menus/freakyMenu/freakyMenu'), 0.5, 102, true);

		RhythmCore.changeBPM(102);

		var bmp = openfl.display.BitmapData.fromFile(Paths.image("menus/checker"));
		bg = new FlxBackdrop(bmp, FlxAxes.XY, 0, 0);
		bg.scale.set(4, 4);
		bg.updateHitbox();
		bg.color = 0xFFaa11fc;
		bg.antialiasing = false;
		add(bg);

		bgDoodles = new FunkinSprite(0, 0, true).loadGraphic(Paths.image('menus/doodles'));
		bgDoodles.scale.set(0.75, 0.75);
		bgDoodles.updateHitbox();
		bgDoodles.screenCenter();
		bgDoodles.color = 0xFFf6ccff;
		bgDoodles.alpha = 0;
		add(bgDoodles);

		viz = new PolygonSpectogram(FlxG.sound.music, 1280, 2, FlxColor.WHITE, 'horizontal');
		viz.waveAmplitude = 720 / 4;
		viz.thickness = 4;
		viz.y = 720 / 2;
		viz.color = 0xFF525252;
		viz.alpha = 0.6;
		add(viz);

		dance = new FunkinSprite(600, 0, true);
		dance.frames = Paths.animated('menus/titlebump');
		dance.animation.addByPrefix('bump', 'Title', 24, false);
		dance.animation.play('bump');
		// dance.visible = false;
		dance.scale.set(0.45, 0.45);
		dance.updateHitbox();
		dance.antialiasing = true;
		add(dance);

		logo = new FunkinSprite(0, 0, true).loadGraphic(Paths.image('menus/logo'));
		logo.scale.set(0.325, 0.325);
		logo.updateHitbox();
		logo.screenCenter(FlxAxes.Y);
		// logo.visible = false;
		logo.antialiasing = true;
		add(logo);

		titleText = new FunkinSprite(0, 0, true);
		titleText.frames = Paths.animated('menus/titleEnter');
		titleText.animation.addByPrefix('idle', "Press Enter to Begin", 24);
		titleText.animation.addByPrefix('press', "ENTER PRESSED", 24, false);
		// titleText.screenCenter(FlxAxes.X);
		titleText.setPosition(100, 600);
		titleText.screenCenter(FlxAxes.X);
		titleText.animation.play('idle');
		titleText.updateHitbox();
		// titleText.visible = false;
		add(titleText);
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);

		if (bg != null) {
			bg.x += 2.5 * (elapsed * 60);
			bg.y += 2.5 * (elapsed * 60);
		}

		if (acceptOption)
			return;

		var accept = Controls.ACCEPT;

		#if mobile
		if (TouchUtil.justPressed())
			accept = true;
		#end

		if (accept) {
			acceptOption = true;
			if (SaveData.data.flashingLights)
				FlxG.camera.flash(FlxColor.WHITE, 1);
			titleText.playAnim('press');
			FlxG.sound.play(Paths.sound('menus/confirmMenu'));
			bg.color = 0xFF1fcd4d;
			new FlxTimer().start(1, function(tmr:FlxTimer) {
				ScriptClass.switchState('MainMenuState');
			});
		}
	}

	override public function beatHit(beat:Float) {
		super.beatHit(beat);

		if (dance != null && beat % 2 == 0) {
			dance.animation.play('bump', true);
		}

		if (logo != null) {
			logo.scale.set(0.325, 0.325);
			FlxTween.tween(logo.scale, {x: 0.3, y: 0.3}, 0.3, {ease: FlxEase.expoOut});
		}
	}

	override public function destroy() {
		if (logo != null)
			logo.destroy();
		if (titleText != null)
			titleText.destroy();

		logo = null;
		titleText = null;

		super.destroy();
	}
}
