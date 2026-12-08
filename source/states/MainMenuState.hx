import core.system.EngineData;
import funkinIE.menus.options.OptionsMenuSubstate;
import flixel.text.FlxTextBorderStyle;
import openfl.display.BlendMode;
import flixel.group.FlxTypedGroup;
import flixel.util.FlxColor;

class MainMenuState extends ScriptState {
	var options:Array<FlxSprite> = [];
	var menuOptions:Array<String> = ['story mode', 'freeplay', 'options', 'gallery', 'credits'];
	var curSelected:Int = 0;

	var acceptOption:Bool = false;

	var buttonOffsets = [[36, 6], [36, 6], [32, 0], [36, 11], [23, 1]];
	var charOffsets = [[100, 73], [70, 40], [69, 79], [67, 55], [80, 62]];

	var bg:FunkinSprite;
	var bgcut:FunkinSprite;
	var bgF:FunkinSprite;
	var sq:FunkinSprite;
	var logo:FunkinSprite;
	var cd1:FunkinSprite;
	var cd2:FunkinSprite;
	var bar:FunkinSprite;
	var overlay:FunkinSprite;

	var accGroup:FlxTypedGroup;
	var buttons:FlxTypedGroup;

	var chars:FlxTypedGroup;

	public function new() {
		super();
	}

	override public function create() {
		super.create();

		MasterAudio.playMenu(Paths.getPath('menus/freakyMenu/freakyMenu', 'music'), 0.6, 102);

		#if DISCORD_ALLOWED
		core.api.DiscordAPI.instance.setPresence({
			state: "In the Menu",
			details: "Infinite Engine",
			largeImageKey: "icon"
		});
		#end

		bg = new FunkinSprite(0, 0, true).loadGraphic(Paths.getPath('menus/main/BGMenuDrawing', 'image'));
		bg.blend = BlendMode.DARKEN;
		add(bg);

		bgF = new FunkinSprite(0, 0, true).loadGraphic(Paths.getPath('menus/freeplay/bg', 'image'));
		bgF.x -= 1280;
		add(bgF);

		bgcut = new FunkinSprite(0, 0, true).loadGraphic(Paths.getPath('menus/freeplay/bgcut', 'image'));
		bgcut.x += 960;
		add(bgcut);

		sq = new FunkinSprite(500, 0, true).loadGraphic(Paths.getPath('menus/main/Squares', 'image'));
		sq.scale.set(1.3, 1);
		sq.alpha = 0.8;
		add(sq);

		logo = new FunkinSprite(650, 100, true).loadGraphic(Paths.getPath('menus/main/PinkLogo', 'image'));
		logo.blend = BlendMode.HARDLIGHT;
		logo.alpha = 0.3;
		add(logo);

		cd1 = new FunkinSprite(500, 570, true).loadGraphic(Paths.getPath('menus/main/disc', 'image'));
		add(cd1);
		cd2 = new FunkinSprite(1150, -100, true).loadGraphic(Paths.getPath('menus/main/disc', 'image'));
		add(cd2);
		bar = new FunkinSprite(0, -45, true).loadGraphic(Paths.getPath('menus/main/bar', 'image'));
		add(bar);

		var black2 = new FunkinSprite(0, 0, true).makeGraphic(1280, 720, FlxColor.PURPLE);
		black2.alpha = 0.25;
		black2.blend = BlendMode.SOFTLIGHT;
		add(black2);

		overlay = new FunkinSprite(-5, 0, true).loadGraphic(Paths.getPath('menus/main/BlackOverlay', 'image'));
		add(overlay);

		chars = new FlxTypedGroup();
		add(chars);

		accGroup = new FlxTypedGroup();
		add(accGroup);

		buttons = new FlxTypedGroup();
		add(buttons);

		for (i in 0...menuOptions.length) {
			var option = menuOptions[i];

			var button = new FunkinSprite(0, 0, true);
			button.frames = Paths.getPath('menus/main/menu buttons', 'animated');
			button.animation.addByPrefix('idle', option + ' basic', 24, true);
			button.animation.addByPrefix('selected', option + ' white', 24, true);
			button.animation.play('idle');
			button.setPosition(-30, 10 + ((i > 2 ? 130 : 125) * i));
			button.scale.set(0.85, 0.85);
			button.ID = i;
			button.antialiasing = true;
			buttons.add(button);

			var char = new FunkinSprite(0, 0, true);
			char.frames = Paths.getPath('menus/main/menu chars', 'animated');
			char.animation.addByPrefix('idle', option + ' idle', 12, true);
			char.animation.addByPrefix('select', option + ' confirm', 24, false);
			char.animation.play('idle');
			char.scale.set(0.8, 0.8);
			char.updateHitbox();
			char.setPosition(logo.x + (logo.width - char.width) / 2, logo.y + (logo.height - char.height) / 2);
			char.visible = false;
			char.ID = i;
			char.antialiasing = true;
			chars.add(char);
		}

		var game:FlxText = new FlxText(FlxG.width * 0.01, FlxG.height * 0.95, FlxG.width, 'Infinite Engine v' + EngineData.version);
		game.setFormat(Paths.getPath('Funkin.otf', 'font'), 24, 0xFFFFFFFF, "left");
		game.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 2, 1);
		game.antialiasing = SaveData.data.antialiasing;
		game.scrollFactor.set(0, 0);
		add(game);

		var modsText:FlxText = new FlxText(FlxG.width * 0.01, FlxG.height * 0.91, FlxG.width, 'Press Tab - Mods Menu');
		modsText.setFormat(Paths.getPath('Funkin.otf', 'font'), 24, 0xFFFFFFFF, "left");
		modsText.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 2, 1);
		modsText.antialiasing = SaveData.data.antialiasing;
		modsText.scrollFactor.set(0, 0);
		add(modsText);

		change(0);
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);

		if (acceptOption)
			return;

		var upP = Controls.UI_UP;
		var downP = Controls.UI_DOWN;
		var accept = Controls.ACCEPT;

		if (downP)
			change(1);
		if (upP)
			change(-1);

		#if mobile
		for (i in 0...options.length) {
			if (TouchUtil.justPressed(options[i])) {
				if (curSelected == i) {
					accept = true;
				} else {
					change(i - curSelected);
				}
			}
		}
		#end

		if (FlxG.keys.justPressed.TAB)
			MusicBeatState.switchState(() -> new funkinIE.menus.ModsState());

		if (FlxG.keys.justPressed.SEVEN)
			MusicBeatState.switchState(() -> new modding.editors.DebugMenu());

		if (accept) {
			FlxG.sound.play(Paths.getPath('menus/confirmMenu', 'sound'));
			if (SaveData.data.flashingLights)
				FlxG.camera.flash(0xFFFFFFFF, 0.4);
			acceptOption = true;

			for (i in 0...chars.members.length) {
				final char = chars.members[i];
				char.animation.play('select', true);
				char.offset.set(charOffsets[i][0], charOffsets[i][1]);
			}
			new FlxTimer().start(1, function() {
				switch (menuOptions[curSelected]) {
					case 'story mode':
						MusicBeatState.switchState(() -> new funkinIE.menus.StoryMenuState());
					case 'freeplay':
						MusicBeatState.switchState(() -> new funkinIE.menus.FreeplayState());
					case 'credits':
						MusicBeatState.switchState(() -> new funkinIE.menus.CreditsState());
					case 'options':
						openSubState(new OptionsMenuSubstate([FlxG.camera]));
						acceptOption = false;
						for (i in 0...chars.members.length) {
							final char = chars.members[i];
							char.animation.play('idle', true);
							char.offset.set(charOffsets[i][0], charOffsets[i][1]);
						}
					case 'gallery', 'achievements':
						acceptOption = false;
						trace('not implemented');
				}
			});
		}

		if (Controls.BACK) {
			acceptOption = true;
			ScriptClass.switchState('TitleState');
		}
	}

	public function change(changeAmount:Int = 0):Void {
		curSelected += changeAmount;

		if (curSelected < 0)
			curSelected = menuOptions.length - 1;
		if (curSelected >= menuOptions.length)
			curSelected = 0;

		if (changeAmount != 0)
			FlxG.sound.play(Paths.getPath('menus/scrollMenu', 'sound'));

		for (button in buttons.members) {
			if (button.ID == curSelected) {
				button.animation.play('selected');
				button.offset.set(buttonOffsets[curSelected][0] * button.scale.x, buttonOffsets[curSelected][1] * button.scale.y);
			} else {
				button.animation.play('idle');
				button.offset.set(0, 0);
			}
		}

		for (c in chars)
			c.visible = c.ID == curSelected;
	}
}
