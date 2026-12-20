function postCreate() {
	final randomNum:Int = FlxG.random.int(1, 59);
	final bg:FunkinSprite = new FunkinSprite(0, 0, true);
	bg.loadGraphic(Paths.image('menus/loading/' + randomNum));
	bg.setGraphicSize(1280, 720);
	bg.updateHitbox();
	bg.screenCenter();
	add(bg);
}