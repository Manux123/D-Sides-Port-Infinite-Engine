import utils.InfiniteUtil;
import flixel.util.FlxStringUtil;
import flixel.text.FlxTextBorderStyle;
import game.PlayStateConfig;

function postCreate() {
	scoreText.text = "Score: 0 • Misses: 0";
	scoreText.setFormat(Paths.getPath('tomo.otf', 'font'), 24, 0xFFFFFFFF, "center");
	scoreText.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 3, 1);

	healthBarBG.y -= 10.5;
	healthBarBG.x -= 6;
	combo.numberOffsetX = 50;
	combo.numberOffsetY = 20;
	comboConfigPos(SaveData.data.downscroll);
}

function postApplyDownscroll(newDownscroll:Bool) {
	healthBarBG.y -= 10.5;
	comboConfigPos(newDownscroll);
}

function comboConfigPos(value:Bool) {
	if (value) {
		combo.x = FlxG.width * 0.85;
		combo.y = FlxG.height * 0.2;
	} else {
		combo.x = FlxG.width * 0.15;
		combo.y = FlxG.height * 0.8;
	}
}

function onUpdateScore(songScore:String, elapsed:Float) {
	if (SaveData.data.botplay)
		scoreText.text = 'BOTPLAY';
	else
		scoreText.text = 'Score: $songScore • Misses: ${PlayStateConfig.misses}';

	return true;
}
