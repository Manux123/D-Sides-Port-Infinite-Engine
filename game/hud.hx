import flixel.util.FlxStringUtil;
import flixel.text.FlxTextBorderStyle;
import funkinIE.game.PlayStateConfig;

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

function onPopUpAnimCancel(sprite:FunkinSprite, ?isRating:Bool = true) {
	sprite.alpha = 1;

	FlxTween.cancelTweensOf(sprite.scale);

	var sx = sprite.scale.x * 1.15;
	var sy = sprite.scale.y * 1.15;

	FlxTween.tween(sprite.scale, {x: sx, y: sy}, 0.07, {
		ease: FlxEase.quadOut,
		onComplete: function(_) {
			if (sprite == null || !sprite.alive || !sprite.exists || sprite.scale == null)
				return;
			FlxTween.tween(sprite.scale, {x: sprite.scale.x / 1.15, y: sprite.scale.y / 1.15}, 0.10, {
				ease: FlxEase.quadIn
			});
		}
	});

	FlxTween.tween(sprite, {alpha: 0}, 0.20, {
		startDelay: 0.45,
		ease: FlxEase.quadIn,
		onComplete: function(_) {
			sprite.kill();
		}
	});

	return true;
}

function comboConfigPos(value:Bool) {
	if (value) {
		combo.x = FlxG.width * 0.85;
		combo.y = FlxG.height * 0.2;
	} else {
		combo.x = FlxG.width * 0.16;
		combo.y = FlxG.height * 0.85;
	}
}

function onUpdateScore(songScore:String, elapsed:Float) {
	if (SaveData.data.botplay)
		scoreText.text = 'BOTPLAY';
	else
		scoreText.text = 'Score: $songScore • Misses: ${PlayStateConfig.misses}';

	return true;
}
